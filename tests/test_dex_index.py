import struct,unittest
from src.stinger_dex_index import index_dex
class DexTest(unittest.TestCase):
 def fixture(self):
  b=bytearray(112);b[:8]=b'dex\n035\0';struct.pack_into('<I',b,32,112);struct.pack_into('<I',b,36,112);struct.pack_into('<I',b,40,0x12345678);return b
 def test_empty_index(self):
  x=index_dex(self.fixture());self.assertEqual(x['methods'],[]);self.assertEqual(x['strings'],[])
 def test_out_of_bounds_table(self):
  x=self.fixture();struct.pack_into('<II',x,56,1,120)
  with self.assertRaises(ValueError):index_dex(x)
 def test_bad_magic(self):
  with self.assertRaises(ValueError):index_dex(bytes(112))

class ClassDataTests(unittest.TestCase):
 def test_method_declaration(self):
  from src.stinger_dex_index import class_data_methods
  self.assertEqual(class_data_methods(bytes([0,0,0,1,0,0,0x81,0x02,0]),1),[(0,257,0)])
 def test_truncated_class_data(self):
  from src.stinger_dex_index import class_data_methods
  with self.assertRaises(ValueError):class_data_methods(bytes([0,0,0,1]),1)

class InvokeDecodeTests(unittest.TestCase):
 def test_invoke_and_bounds(self):
  from src.stinger_dex_index import decode_known_invokes
  header=bytearray(16);struct.pack_into('<I',header,12,4)
  code=bytes(header)+struct.pack('<HHHH',0x0071,0,0,0x000f)
  calls=decode_known_invokes(b'x'+code,1,[{'class':'Lx;','name':'f'}])
  self.assertEqual(calls[0]['method']['name'],'f')
  with self.assertRaises(ValueError):decode_known_invokes(b'x'+code,1,[])
 def test_unknown_opcode_fails_closed(self):
  from src.stinger_dex_index import decode_known_invokes
  h=bytearray(16);struct.pack_into('<I',h,12,1)
  with self.assertRaises(ValueError):decode_known_invokes(b'x'+h+b'\xff\x00',1,[])
