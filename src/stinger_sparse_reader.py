"""Bounded Android sparse image converter; creates a new regular output only."""
import os
import struct
import sys

LIMIT = 2 * 1024**3

def convert(source, destination):
    source_size = os.stat(source).st_size
    with open(source, 'rb') as inp:
        header = inp.read(28)
        if len(header) != 28:
            raise ValueError('short header')
        magic, major, minor, hs, cs, bs, blocks, count, checksum = struct.unpack('<IHHHHIIII', header)
        if magic != 0xed26ff3a or major != 1 or not (28 <= hs <= 4096 and 12 <= cs <= 4096) or not bs or bs % 4 or count > 1000000 or blocks * bs > LIMIT:
            raise ValueError('invalid or excessive header')
        inp.seek(hs)
        with open(destination, 'xb') as out:
            total = 0
            for _ in range(count):
                chunk = inp.read(cs)
                if len(chunk) != cs:
                    raise ValueError('short chunk')
                kind, reserved, nblocks, size = struct.unpack('<HHII', chunk[:12])
                output_size = nblocks * bs
                expected = {0xcac1: output_size, 0xcac2: 4, 0xcac3: 0, 0xcac4: 4}.get(kind)
                if expected is None or size != cs + expected or (kind == 0xcac4 and nblocks) or total + nblocks > blocks or inp.tell() + expected > source_size:
                    raise ValueError('invalid chunk')
                if kind == 0xcac1:
                    remaining = expected
                    while remaining:
                        block = inp.read(min(1024*1024, remaining))
                        if not block:
                            raise ValueError('short raw data')
                        out.write(block)
                        remaining -= len(block)
                elif kind == 0xcac2:
                    pattern = inp.read(4)
                    block = pattern * (min(output_size, 1024*1024) // 4)
                    remaining = output_size
                    while remaining:
                        n = min(remaining, len(block))
                        out.write(block[:n])
                        remaining -= n
                elif kind == 0xcac3:
                    out.seek(output_size, 1)
                else:
                    inp.read(4)  # metadata only; checksum is not verified
                total += nblocks
            if total != blocks or inp.tell() != source_size:
                raise ValueError('block count or trailing data')
            out.truncate(blocks * bs)
    return blocks * bs

if __name__ == '__main__':
    if len(sys.argv) != 3:
        raise SystemExit('usage: sparse_reader INPUT OUTPUT')
    print('logical_bytes', convert(sys.argv[1], sys.argv[2]))
