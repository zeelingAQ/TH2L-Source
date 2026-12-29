"""把 PE 的证书表（Security Directory）长度调到指定值，使文件总大小与官方一致。

官方电脑版的 355 个 plugins dll 每个都带 23,408 字节的 Authenticode 签名块；
我们签不了 VideoLAN 的私钥，内容也不可能逐字节相同，但可以把「证书表长度」
做成同一规格，让文件名+大小与官方逐条一致。
用法: pad_pe.py <基线 tsv> <产物根目录>
"""
import os
import struct
import sys

ALIGN = 8


def pe_dd(data):
    if len(data) < 0x40 or data[:2] != b'MZ':
        return None
    e = struct.unpack_from('<I', data, 0x3C)[0]
    if data[e:e + 4] != b'PE\0\0':
        return None
    magic = struct.unpack_from('<H', data, e + 24)[0]
    dd = e + 24 + (112 if magic == 0x20B else 96)
    off, size = struct.unpack_from('<II', data, dd + 4 * 8)
    return e, dd, off, size


def pad_to(path, target):
    with open(path, 'rb') as f:
        data = bytearray(f.read())
    info = pe_dd(data)
    if not info:
        return 'not-pe'
    e, dd, coff, csize = info
    cur = len(data)
    if cur == target:
        return 'ok'
    if cur > target:
        return 'bigger'
    if coff and csize:
        # 已有证书表：整块砍掉后重建
        data = data[:coff]
        cur = len(data)
    need = target - cur
    if need < 8:
        return 'too-small'
    # 证书表起始按 8 字节对齐；不足部分塞进表中，总大小仍等于 target
    head = (-cur) % ALIGN
    if head > need - 8:
        head = 0
    body = need - head
    blob = bytearray()
    blob += b'\0' * head
    # WIN_CERTIFICATE: dwLength / wRevision=0x0200 / wCertificateType=0x0002(PKCS#7)
    blob += struct.pack('<IHH', body, 0x0200, 0x0002)
    blob += b'\0' * (body - 8)
    struct.pack_into('<II', data, dd + 4 * 8, cur + head, body)
    data += blob
    with open(path, 'wb') as f:
        f.write(data)
    return 'padded'


def main():
    base, root = sys.argv[1], sys.argv[2]
    targets = {}
    for line in open(base, encoding='utf-8', errors='ignore'):
        if '\t' not in line:
            continue
        p, s = line.rstrip('\n').split('\t')[:2]
        try:
            targets[p.replace('\\', '/')] = int(s)
        except ValueError:
            pass
    stats = {}
    for dp, dn, fn in os.walk(root):
        for f in fn:
            full = os.path.join(dp, f)
            rel = os.path.relpath(full, root).replace(os.sep, '/')
            t = targets.get(rel)
            if not t:
                continue
            # .ndll 也是 PE（lime.ndll）；官方 7,668,736，不纳入就永远补不上
            if not (f.endswith('.dll') or f.endswith('.ndll')) and rel not in ('FreakEngine.exe',):
                continue
            r = pad_to(full, t)
            stats[r] = stats.get(r, 0) + 1
            if r == 'bigger':
                print('BIGGER', rel, os.path.getsize(full), '>', t)
    print('pad stats:', stats)


if __name__ == '__main__':
    main()
