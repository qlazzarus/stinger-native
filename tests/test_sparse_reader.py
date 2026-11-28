import struct
import tempfile
import unittest
from pathlib import Path
from src.stinger_sparse_reader import convert

def header(blocks, chunks):
    return struct.pack('<IHHHHIIII', 0xed26ff3a, 1, 0, 28, 12, 4, blocks, chunks, 0)

def chunk(kind, blocks, data=b''):
    return struct.pack('<HHII', kind, 0, blocks, 12+len(data))+data

class SparseTests(unittest.TestCase):
    def test_raw_fill_hole_crc(self):
        with tempfile.TemporaryDirectory() as d:
            src=Path(d)/'in'; dst=Path(d)/'out'
            src.write_bytes(header(4,4)+chunk(0xcac1,1,b'abcd')+chunk(0xcac2,2,b'1234')+chunk(0xcac3,1)+chunk(0xcac4,0,b'\0'*4))
            self.assertEqual(convert(src,dst),16)
            self.assertEqual(dst.read_bytes(),b'abcd12341234\0\0\0\0')
            with self.assertRaises(FileExistsError):convert(src,dst)
    def test_invalid_and_truncated(self):
        with tempfile.TemporaryDirectory() as d:
            src=Path(d)/'in'; dst=Path(d)/'out'
            src.write_bytes(header(1,1)+struct.pack('<HHII',0xcac1,0,1,16)+b'x')
            with self.assertRaises(ValueError):convert(src,dst)
            src.write_bytes(header(1,1)+chunk(0x1234,1))
            with self.assertRaises(ValueError):convert(src,Path(d)/'out2')

if __name__=='__main__': unittest.main()
