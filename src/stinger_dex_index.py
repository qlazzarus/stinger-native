"""Bounded, non-executing DEX index of strings, types and method references."""
import struct

LIMIT=300000

def index_dex(data):
 if len(data)<112 or data[:4]!=b'dex\n' or data[7]!=0:raise ValueError('invalid DEX magic/header')
 u16=lambda p:struct.unpack_from('<H',data,p)[0]
 u32=lambda p:struct.unpack_from('<I',data,p)[0]
 if u32(32)!=len(data) or u32(36)<112 or u32(40)!=0x12345678:raise ValueError('invalid DEX size/endian')
 def table(sizeoff,width):
  n=u32(sizeoff);offset=u32(sizeoff+4)
  if n>LIMIT or (n and (offset<112 or offset+width*n>len(data))):raise ValueError('invalid table')
  return n,offset
 ns,so=table(56,4);nt,to=table(64,4);nm,mo=table(88,8);nc,co=table(96,32)
 def sdata(offset):
  if offset>=len(data):raise ValueError('string offset')
  q=offset
  for i in range(5):
   if q>=len(data):raise ValueError('truncated ULEB')
   b=data[q];q+=1
   if not b&128:break
  else:raise ValueError('invalid ULEB')
  end=data.find(b'\0',q,min(len(data),q+1024*1024))
  if end<0:raise ValueError('unterminated string')
  return data[q:end].decode('utf-8','replace')
 strings=[sdata(u32(so+4*i)) for i in range(ns)]
 def stridx(i):
  if i>=len(strings):raise ValueError('invalid string index')
  return strings[i]
 types=[stridx(u32(to+4*i)) for i in range(nt)]
 def typeidx(i):
  if i>=len(types):raise ValueError('invalid type index')
  return types[i]
 methods=[]
 for i in range(nm):
  q=mo+8*i;methods.append({'class':typeidx(u16(q)),'name':stridx(u32(q+4))})
 classes=[typeidx(u32(co+32*i)) for i in range(nc)]
 return {'strings':strings,'types':types,'methods':methods,'classes':classes}

def class_data_methods(data, offset):
 """Return encoded method indexes, flags and code offsets with ULEB bounds checks."""
 def get(p):
  value=0
  for shift in range(0,35,7):
   if p>=len(data):raise ValueError('truncated class data')
   b=data[p];p+=1;value|=(b&127)<<shift
   if not b&128:return value,p
  raise ValueError('invalid class data ULEB')
 p=offset;counts=[]
 for _ in range(4):
  n,p=get(p)
  if n>LIMIT:raise ValueError('class data count limit')
  counts.append(n)
 for _ in range(counts[0]+counts[1]):
  _,p=get(p);_,p=get(p)
 result=[]
 for n in counts[2:]:
  index=0
  for _ in range(n):
   delta,p=get(p);access,p=get(p);code,p=get(p);index+=delta
   if code and (code+16>len(data)):raise ValueError('invalid code offset')
   result.append((index,access,code))
 return result

def decode_known_invokes(data, code_offset, methods):
 """Walk a limited opcode subset, failing closed on unknown instructions."""
 if not code_offset or code_offset+16>len(data):raise ValueError('bad code item')
 count=struct.unpack_from('<I',data,code_offset+12)[0]
 start=code_offset+16
 if count>100000 or start+count*2>len(data):raise ValueError('invalid instruction size')
 words=struct.unpack_from('<'+'H'*count,data,start)
 widths={0x01:1,0x0a:1,0x0c:1,0x0d:1,0x0f:1,0x12:1,0x1a:2,0x21:1,0x22:2,0x28:1,0x29:2,0x35:2,0x38:2,0x39:2,0x46:2,0x6e:3,0x70:3,0x71:3,0x76:3,0xd8:2}
 invocations=[];pc=0
 while pc<count:
  opcode=words[pc]&255;width=widths.get(opcode)
  if width is None or pc+width>count:raise ValueError(f'unsupported instruction {opcode:02x} at {pc}')
  if opcode in (0x6e,0x70,0x71,0x76):
   index=words[pc+1]
   if index>=len(methods):raise ValueError('invalid invoke method index')
   invocations.append({'pc':pc,'opcode':hex(opcode),'method':methods[index]})
  pc+=width
 return invocations
