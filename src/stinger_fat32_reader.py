"""Read-only FAT32 image reader for bounded, non-mutating content access.

The image is opened O_RDONLY|O_NOFOLLOW and is never written. Only the
requested byte ranges are read; whole-image extraction is not provided.
"""
import os
import stat
import struct

SECTOR = 512
SHORT_ENTRY = 32
ATTR_LFN = 0x0F
ATTR_DIR = 0x10
ATTR_VOLUME = 0x08


class Fat32Volume:
    def __init__(self, path, partition_offset):
        if partition_offset < 0 or partition_offset % SECTOR:
            raise ValueError('partition offset must be non-negative and sector aligned')
        fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW)
        self._fh = os.fdopen(fd, 'rb')
        info = os.fstat(self._fh.fileno())
        if not stat.S_ISREG(info.st_mode):
            raise ValueError('image is not a regular file')
        self.size = info.st_size
        self.partition_offset = partition_offset
        boot = self._read_at(partition_offset, SECTOR)
        if boot[510:512] != b'\x55\xaa':
            raise ValueError('missing boot signature')
        self.bytes_per_sector = struct.unpack_from('<H', boot, 11)[0]
        self.sectors_per_cluster = boot[13]
        reserved = struct.unpack_from('<H', boot, 14)[0]
        fat_count = boot[16]
        fat_sectors = struct.unpack_from('<I', boot, 36)[0]
        self.root_cluster = struct.unpack_from('<I', boot, 44)[0]
        total_sectors = struct.unpack_from('<I', boot, 32)[0]
        if self.bytes_per_sector != SECTOR:
            raise ValueError('unsupported sector size')
        if self.sectors_per_cluster not in (1, 2, 4, 8, 16, 32, 64, 128):
            raise ValueError('unsupported cluster size')
        if boot[82:90] != b'FAT32   ':
            raise ValueError('not a FAT32 volume')
        self.cluster_size = self.bytes_per_sector * self.sectors_per_cluster
        self.fat_offset = partition_offset + reserved * self.bytes_per_sector
        self.data_offset = (partition_offset
                            + (reserved + fat_count * fat_sectors) * self.bytes_per_sector)
        self.cluster_count = (total_sectors - reserved - fat_count * fat_sectors) // self.sectors_per_cluster
        self._fat_cache = {}

    def close(self):
        self._fh.close()

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        self.close()

    def _read_at(self, offset, length):
        if offset < 0 or length < 0 or offset + length > self.size:
            raise ValueError('read outside image')
        self._fh.seek(offset)
        data = self._fh.read(length)
        if len(data) != length:
            raise IOError('short read')
        return data

    def _fat_sector(self, index):
        if index not in self._fat_cache:
            if len(self._fat_cache) > 4096:
                self._fat_cache.clear()
            self._fat_cache[index] = self._read_at(self.fat_offset + index * SECTOR, SECTOR)
        return self._fat_cache[index]

    def next_cluster(self, cluster):
        entry = cluster * 4
        value = struct.unpack_from('<I', self._fat_sector(entry // SECTOR), entry % SECTOR)[0]
        value &= 0x0FFFFFFF
        if value >= 0x0FFFFFF8:
            return None
        if value == 0x0FFFFFF7 or value < 2 or value >= self.cluster_count + 2:
            raise ValueError('corrupt FAT chain at cluster %d' % cluster)
        return value

    def chain(self, cluster, limit=None):
        seen = set()
        result = []
        current = cluster
        while current is not None:
            if current in seen:
                raise ValueError('FAT loop at cluster %d' % current)
            seen.add(current)
            result.append(current)
            if limit is not None and len(result) > limit:
                raise ValueError('cluster chain exceeds limit')
            current = self.next_cluster(current)
        return result

    def cluster_bytes(self, cluster, length=None):
        offset = self.data_offset + (cluster - 2) * self.cluster_size
        if length is None:
            length = self.cluster_size
        return self._read_at(offset, length)

    def read_chain(self, chain, length):
        capacity = len(chain) * self.cluster_size
        if length > capacity:
            raise IOError('requested length exceeds cluster chain capacity')
        parts = []
        remaining = length
        for cluster in chain:
            if remaining <= 0:
                break
            take = min(self.cluster_size, remaining)
            parts.append(self.cluster_bytes(cluster, take))
            remaining -= take
        return b''.join(parts)

    def read_range(self, chain, offset, length):
        """Read length bytes starting at offset inside a file described by chain."""
        if offset < 0 or length < 0 or length > len(chain) * self.cluster_size - offset:
            raise ValueError('range outside file')
        parts = []
        remaining = length
        index = offset // self.cluster_size
        skip = offset % self.cluster_size
        while remaining > 0:
            take = min(self.cluster_size - skip, remaining)
            parts.append(self.cluster_bytes(chain[index], skip + take)[skip:])
            remaining -= take
            index += 1
            skip = 0
        return b''.join(parts)
