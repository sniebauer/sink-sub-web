SINKSUB.EXE SHA256 d9f2c256d946d6127bb95ece9ddda03a8eea8534d607729da4d652f3a0a4ca33
Addresses are segment 1 offsets; file offset = address + 0x0a00.
Unresolved far calls are NE import relocations, not literal runtime destinations.


timers
0e2b: 33f6               xor      si, si
0e2d: eb47               jmp      0xe76
0e2f: 57                 push     di
0e30: 56                 push     si
0e31: 6a32               push     0x32
0e33: 68ffff             push     0xffff
0e36: 68ffff             push     0xffff
0e39: 9affff0000         lcall    0, 0xffff
0e3e: 8bde               mov      bx, si
0e40: d1e3               shl      bx, 1
0e42: 8d56ee             lea      dx, [bp - 0x12]
0e45: 03da               add      bx, dx
0e47: 8907               mov      word ptr [bx], ax
0e49: 8bde               mov      bx, si
0e4b: d1e3               shl      bx, 1
0e4d: 8d46ee             lea      ax, [bp - 0x12]
0e50: 03d8               add      bx, ax
0e52: 833f00             cmp      word ptr [bx], 0
0e55: 751e               jne      0xe75
0e57: 57                 push     di
0e58: 16                 push     ss
0e59: 68a305             push     0x5a3
0e5c: 16                 push     ss
0e5d: 68b605             push     0x5b6
0e60: 6a10               push     0x10
0e62: 9affff0000         lcall    0, 0xffff
0e67: 57                 push     di
0e68: 6a02               push     2
0e6a: 6a00               push     0
0e6c: 6a00               push     0
0e6e: 6a00               push     0
0e70: 9affff0000         lcall    0, 0xffff
0e75: 46                 inc      si
0e76: 83fe01             cmp      si, 1
0e79: 7cb4               jl       0xe2f
0e7b: 57                 push     di
0e7c: 6a01               push     1
0e7e: 688813             push     0x1388
0e81: 68ffff             push     0xffff
0e84: 68ffff             push     0xffff
0e87: 9affff0000         lcall    0, 0xffff

keyboard
13a2: 8b5e0a             mov      bx, word ptr [bp + 0xa]
13a5: 83eb22             sub      bx, 0x22
13a8: 83fb11             cmp      bx, 0x11
13ab: 7603               jbe      0x13b0
13ad: e9a201             jmp      0x1552
13b0: d1e3               shl      bx, 1
13b2: 2effa7bf1a         jmp      word ptr cs:[bx + 0x1abf]
13b7: 833eaa0efd         cmp      word ptr [0xeaa], -3
13bc: 7e0b               jle      0x13c9
13be: 833e5e0200         cmp      word ptr [0x25e], 0
13c3: 7504               jne      0x13c9
13c5: ff0eaa0e           dec      word ptr [0xeaa]
13c9: 33d2               xor      dx, dx
13cb: 33c0               xor      ax, ax
13cd: e9b306             jmp      0x1a83
13d0: 833eaa0e03         cmp      word ptr [0xeaa], 3
13d5: 7d0b               jge      0x13e2
13d7: 833e5e0200         cmp      word ptr [0x25e], 0
13dc: 7504               jne      0x13e2
13de: ff06aa0e           inc      word ptr [0xeaa]
13e2: 33d2               xor      dx, dx
13e4: 33c0               xor      ax, ax
13e6: e99a06             jmp      0x1a83
13e9: 833e8c0e00         cmp      word ptr [0xe8c], 0
13ee: 7503               jne      0x13f3
13f0: e9a200             jmp      0x1495
13f3: 833e5e0200         cmp      word ptr [0x25e], 0
13f8: 7403               je       0x13fd
13fa: e99800             jmp      0x1495
13fd: be0900             mov      si, 9
1400: e98a00             jmp      0x148d
1403: 8bc6               mov      ax, si
1405: ba2800             mov      dx, 0x28
1408: f7ea               imul     dx
140a: 8bd8               mov      bx, ax
140c: 83bf9c0e13         cmp      word ptr [bx + 0xe9c], 0x13
1411: 7579               jne      0x148c
1413: 8bc6               mov      ax, si
1415: ba2800             mov      dx, 0x28
1418: f7ea               imul     dx
141a: 8b169a0e           mov      dx, word ptr [0xe9a]
141e: 8bd8               mov      bx, ax
1420: 89979a0e           mov      word ptr [bx + 0xe9a], dx
1424: 8bc6               mov      ax, si
1426: ba2800             mov      dx, 0x28
1429: f7ea               imul     dx
142b: 8bd8               mov      bx, ax
142d: c7879c0e6200       mov      word ptr [bx + 0xe9c], 0x62
1433: 8bc6               mov      ax, si
1435: ba2800             mov      dx, 0x28
1438: f7ea               imul     dx
143a: 8bd8               mov      bx, ax
143c: c787ac0e0100       mov      word ptr [bx + 0xeac], 1
1442: 8bc6               mov      ax, si
1444: ba2800             mov      dx, 0x28
1447: f7ea               imul     dx
1449: 8bd8               mov      bx, ax
144b: c787b60e0c00       mov      word ptr [bx + 0xeb6], 0xc
1451: 8bc6               mov      ax, si
1453: ba2800             mov      dx, 0x28
1456: f7ea               imul     dx
1458: 8b16f212           mov      dx, word ptr [0x12f2]
145c: 8bd8               mov      bx, ax
145e: 8997bc0e           mov      word ptr [bx + 0xebc], dx
1462: 8bc6               mov      ax, si
1464: ba2800             mov      dx, 0x28
1467: f7ea               imul     dx
1469: 8b16f412           mov      dx, word ptr [0x12f4]
146d: 8bd8               mov      bx, ax
146f: 8997be0e           mov      word ptr [bx + 0xebe], dx
1473: ff0e8c0e           dec      word ptr [0xe8c]
1477: 6a02               push     2
1479: e87918             call     0x2cf5
147c: 83c402             add      sp, 2
147f: 6a01               push     1
1481: 68a200             push     0xa2
1484: e8542d             call     0x41db
1487: 83c404             add      sp, 4
148a: eb09               jmp      0x1495
148c: 46                 inc      si
148d: 83fe11             cmp      si, 0x11
1490: 7d03               jge      0x1495
1492: e96eff             jmp      0x1403
1495: 33d2               xor      dx, dx
1497: 33c0               xor      ax, ax
1499: e9e705             jmp      0x1a83
149c: 833e8c0e00         cmp      word ptr [0xe8c], 0
14a1: 7503               jne      0x14a6
14a3: e9a500             jmp      0x154b
14a6: 833e5e0200         cmp      word ptr [0x25e], 0
14ab: 7403               je       0x14b0
14ad: e99b00             jmp      0x154b
14b0: be0900             mov      si, 9
14b3: e98d00             jmp      0x1543
14b6: 8bc6               mov      ax, si
14b8: ba2800             mov      dx, 0x28
14bb: f7ea               imul     dx
14bd: 8bd8               mov      bx, ax
14bf: 83bf9c0e13         cmp      word ptr [bx + 0xe9c], 0x13
14c4: 757c               jne      0x1542
14c6: 8bc6               mov      ax, si
14c8: ba2800             mov      dx, 0x28
14cb: f7ea               imul     dx
14cd: 8b169a0e           mov      dx, word ptr [0xe9a]
14d1: 83c269             add      dx, 0x69
14d4: 8bd8               mov      bx, ax
14d6: 89979a0e           mov      word ptr [bx + 0xe9a], dx
14da: 8bc6               mov      ax, si
14dc: ba2800             mov      dx, 0x28
14df: f7ea               imul     dx
14e1: 8bd8               mov      bx, ax
14e3: c7879c0e6200       mov      word ptr [bx + 0xe9c], 0x62
14e9: 8bc6               mov      ax, si
14eb: ba2800             mov      dx, 0x28
14ee: f7ea               imul     dx
14f0: 8bd8               mov      bx, ax
14f2: c787ac0e0100       mov      word ptr [bx + 0xeac], 1
14f8: 8bc6               mov      ax, si
14fa: ba2800             mov      dx, 0x28
14fd: f7ea               imul     dx
14ff: 8bd8               mov      bx, ax
1501: c787b60e0c00       mov      word ptr [bx + 0xeb6], 0xc
1507: 8bc6               mov      ax, si
1509: ba2800             mov      dx, 0x28
150c: f7ea               imul     dx
150e: 8b16f212           mov      dx, word ptr [0x12f2]
1512: 8bd8               mov      bx, ax
1514: 8997bc0e           mov      word ptr [bx + 0xebc], dx
1518: 8bc6               mov      ax, si
151a: ba2800             mov      dx, 0x28
151d: f7ea               imul     dx
151f: 8b16f412           mov      dx, word ptr [0x12f4]
1523: 8bd8               mov      bx, ax
1525: 8997be0e           mov      word ptr [bx + 0xebe], dx
1529: ff0e8c0e           dec      word ptr [0xe8c]
152d: 6a02               push     2
152f: e8c317             call     0x2cf5
1532: 83c402             add      sp, 2
1535: 6a01               push     1
1537: 68a200             push     0xa2
153a: e89e2c             call     0x41db
153d: 83c404             add      sp, 4
1540: eb09               jmp      0x154b
1542: 46                 inc      si
1543: 83fe11             cmp      si, 0x11
1546: 7d03               jge      0x154b
1548: e96bff             jmp      0x14b6
154b: 33d2               xor      dx, dx
154d: 33c0               xor      ax, ax

level_completion
18d6: 6a00               push     0
18d8: 68a700             push     0xa7
18db: e8fd28             call     0x41db
18de: 83c404             add      sp, 4
18e1: 833e561300         cmp      word ptr [0x1356], 0
18e6: 7533               jne      0x191b
18e8: 833e5a1308         cmp      word ptr [0x135a], 8
18ed: 7c2c               jl       0x191b
18ef: ff36d012           push     word ptr [0x12d0]
18f3: 16                 push     ss
18f4: 689507             push     0x795
18f7: 16                 push     ss
18f8: 681d08             push     0x81d
18fb: 6a10               push     0x10
18fd: 9affff0000         lcall    0, 0xffff
1902: ff36d012           push     word ptr [0x12d0]
1906: 680204             push     0x402
1909: 6a00               push     0
190b: 6a00               push     0
190d: 6a00               push     0
190f: 9affff0000         lcall    0, 0xffff
1914: 33d2               xor      dx, dx
1916: 33c0               xor      ax, ax
1918: e96801             jmp      0x1a83
191b: 833e5a1314         cmp      word ptr [0x135a], 0x14
1920: 7d04               jge      0x1926
1922: ff065a13           inc      word ptr [0x135a]
1926: e81617             call     0x303f

timer_dispatch
1ae3: 8cd0               mov      ax, ss
1ae5: 90                 nop
1ae6: 45                 inc      bp
1ae7: 55                 push     bp
1ae8: 8bec               mov      bp, sp
1aea: 1e                 push     ds
1aeb: 8ed8               mov      ds, ax
1aed: 83ec08             sub      sp, 8
1af0: 56                 push     si
1af1: 57                 push     di
1af2: 833e420e00         cmp      word ptr [0xe42], 0
1af7: 740a               je       0x1b03
1af9: ff0e420e           dec      word ptr [0xe42]
1afd: 7504               jne      0x1b03
1aff: ff16400e           call     word ptr [0xe40]
1b03: 833e600200         cmp      word ptr [0x260], 0
1b08: 7503               jne      0x1b0d
1b0a: e96203             jmp      0x1e6f
1b0d: 833e5e0200         cmp      word ptr [0x25e], 0
1b12: 7403               je       0x1b17
1b14: e95803             jmp      0x1e6f
1b17: 837e0a01           cmp      word ptr [bp + 0xa], 1
1b1b: 7556               jne      0x1b73
1b1d: 6a11               push     0x11
1b1f: 68a300             push     0xa3
1b22: e8b626             call     0x41db
1b25: 83c404             add      sp, 4
1b28: a1860e             mov      ax, word ptr [0xe86]
1b2b: ff0e860e           dec      word ptr [0xe86]
1b2f: 0bc0               or       ax, ax
1b31: 7523               jne      0x1b56
1b33: b80800             mov      ax, 8
1b36: 2b068e0e           sub      ax, word ptr [0xe8e]
1b3a: 3d0300             cmp      ax, 3
1b3d: 7c11               jl       0x1b50
1b3f: 833e7c0e00         cmp      word ptr [0xe7c], 0
1b44: 750a               jne      0x1b50
1b46: 833e561300         cmp      word ptr [0x1356], 0
1b4b: 7503               jne      0x1b50
1b4d: e80620             call     0x3b56
1b50: c706860e0700       mov      word ptr [0xe86], 7
1b56: a15a13             mov      ax, word ptr [0x135a]
1b59: ba0a00             mov      dx, 0xa
1b5c: f7ea               imul     dx
1b5e: ba0a00             mov      dx, 0xa
1b61: 8bd8               mov      bx, ax
1b63: 2b976402           sub      dx, word ptr [bx + 0x264]
1b67: 2b16840e           sub      dx, word ptr [0xe84]
1b6b: 83fa01             cmp      dx, 1
1b6e: 7c03               jl       0x1b73
1b70: e8a622             call     0x3e19
1b73: ff36d012           push     word ptr [0x12d0]
1b77: 9affff0000         lcall    0, 0xffff
1b7c: 8946fc             mov      word ptr [bp - 4], ax
1b7f: ff76fc             push     word ptr [bp - 4]
1b82: 9affff0000         lcall    0, 0xffff
1b87: 8946fa             mov      word ptr [bp - 6], ax
1b8a: ff76fc             push     word ptr [bp - 4]
1b8d: 9affff0000         lcall    0, 0xffff
1b92: 8bf8               mov      di, ax
1b94: ff76fa             push     word ptr [bp - 6]
1b97: ff36d612           push     word ptr [0x12d6]
1b9b: 9affff0000         lcall    0, 0xffff
1ba0: 8946f8             mov      word ptr [bp - 8], ax
1ba3: 57                 push     di
1ba4: ff36d812           push     word ptr [0x12d8]
1ba8: 9affff0000         lcall    0, 0xffff
1bad: 8946f6             mov      word ptr [bp - 0xa], ax
1bb0: 33f6               xor      si, si
1bb2: e9f400             jmp      0x1ca9
1bb5: 8bc6               mov      ax, si
1bb7: ba2800             mov      dx, 0x28
1bba: f7ea               imul     dx
1bbc: 8bd8               mov      bx, ax
1bbe: 8b9f980e           mov      bx, word ptr [bx + 0xe98]
1bc2: 4b                 dec      bx
1bc3: 83fb08             cmp      bx, 8
1bc6: 7603               jbe      0x1bcb
1bc8: e9dd00             jmp      0x1ca8
1bcb: d1e3               shl      bx, 1
1bcd: 2effa77a1e         jmp      word ptr cs:[bx + 0x1e7a]
1bd2: 8bc6               mov      ax, si
1bd4: ba2800             mov      dx, 0x28
1bd7: f7ea               imul     dx
1bd9: 8bd8               mov      bx, ax
1bdb: 8b87a60e           mov      ax, word ptr [bx + 0xea6]
1bdf: 50                 push     ax
1be0: 8bc6               mov      ax, si
1be2: ba2800             mov      dx, 0x28
1be5: f7ea               imul     dx
1be7: 8bd8               mov      bx, ax
1be9: 58                 pop      ax
1bea: 3b87a20e           cmp      ax, word ptr [bx + 0xea2]
1bee: 7c0a               jl       0x1bfa
1bf0: 56                 push     si
1bf1: e87106             call     0x2265
1bf4: 83c402             add      sp, 2
1bf7: e9ae00             jmp      0x1ca8
1bfa: 8bc6               mov      ax, si
1bfc: ba2800             mov      dx, 0x28
1bff: f7ea               imul     dx
1c01: 8bd8               mov      bx, ax
1c03: ff87a60e           inc      word ptr [bx + 0xea6]
1c07: e99e00             jmp      0x1ca8
1c0a: e99b00             jmp      0x1ca8
1c0d: 56                 push     si
1c0e: e8750a             call     0x2686
1c11: 83c402             add      sp, 2
1c14: e99100             jmp      0x1ca8
1c17: 56                 push     si
1c18: e8250b             call     0x2740
1c1b: 83c402             add      sp, 2
1c1e: e98700             jmp      0x1ca8
1c21: 56                 push     si
1c22: e8f314             call     0x3118
1c25: 83c402             add      sp, 2
1c28: eb7e               jmp      0x1ca8
1c2a: 56                 push     si
1c2b: e8580e             call     0x2a86
1c2e: 83c402             add      sp, 2
1c31: 833e8e0e00         cmp      word ptr [0xe8e], 0
1c36: 7570               jne      0x1ca8
1c38: 833e600200         cmp      word ptr [0x260], 0
1c3d: 7469               je       0x1ca8
1c3f: ff36d012           push     word ptr [0x12d0]
1c43: 680104             push     0x401
1c46: 6a00               push     0
1c48: 6a00               push     0
1c4a: 6a00               push     0
1c4c: 9affff0000         lcall    0, 0xffff
1c51: c70660020000       mov      word ptr [0x260], 0
1c57: eb4f               jmp      0x1ca8
1c59: eb4d               jmp      0x1ca8
1c5b: 56                 push     si
1c5c: e84816             call     0x32a7
1c5f: 83c402             add      sp, 2
1c62: eb44               jmp      0x1ca8
1c64: e8181a             call     0x367f
1c67: eb3f               jmp      0x1ca8
1c69: 56                 push     si
1c6a: e83620             call     0x3ca3
1c6d: 83c402             add      sp, 2
1c70: eb36               jmp      0x1ca8
1c72: 8bc6               mov      ax, si
1c74: ba2800             mov      dx, 0x28
1c77: f7ea               imul     dx
1c79: 8bd8               mov      bx, ax
1c7b: 8b87a60e           mov      ax, word ptr [bx + 0xea6]
1c7f: 50                 push     ax
1c80: 8bc6               mov      ax, si
1c82: ba2800             mov      dx, 0x28
1c85: f7ea               imul     dx
1c87: 8bd8               mov      bx, ax
1c89: 58                 pop      ax
1c8a: 3b87a20e           cmp      ax, word ptr [bx + 0xea2]
1c8e: 7c09               jl       0x1c99
1c90: 56                 push     si
1c91: e8a322             call     0x3f37
1c94: 83c402             add      sp, 2
1c97: eb0f               jmp      0x1ca8
1c99: 8bc6               mov      ax, si
1c9b: ba2800             mov      dx, 0x28
1c9e: f7ea               imul     dx
1ca0: 8bd8               mov      bx, ax
1ca2: ff87a60e           inc      word ptr [bx + 0xea6]
1ca6: eb00               jmp      0x1ca8
1ca8: 46                 inc      si
1ca9: 83fe1b             cmp      si, 0x1b
1cac: 7d03               jge      0x1cb1
1cae: e904ff             jmp      0x1bb5

object_initialization
1e8c: 56                 push     si
1e8d: 33f6               xor      si, si
1e8f: 8bc6               mov      ax, si
1e91: ba2800             mov      dx, 0x28
1e94: f7ea               imul     dx
1e96: 8bd8               mov      bx, ax
1e98: c787980e0100       mov      word ptr [bx + 0xe98], 1
1e9e: 8bc6               mov      ax, si
1ea0: ba2800             mov      dx, 0x28
1ea3: f7ea               imul     dx
1ea5: 8bd8               mov      bx, ax
1ea7: c7879a0e0901       mov      word ptr [bx + 0xe9a], 0x109
1ead: 8bc6               mov      ax, si
1eaf: ba2800             mov      dx, 0x28
1eb2: f7ea               imul     dx
1eb4: 8bd8               mov      bx, ax
1eb6: c7879c0e5400       mov      word ptr [bx + 0xe9c], 0x54
1ebc: 8bc6               mov      ax, si
1ebe: ba2800             mov      dx, 0x28
1ec1: f7ea               imul     dx
1ec3: 8bd8               mov      bx, ax
1ec5: c7879e0e6e00       mov      word ptr [bx + 0xe9e], 0x6e
1ecb: 8bc6               mov      ax, si
1ecd: ba2800             mov      dx, 0x28
1ed0: f7ea               imul     dx
1ed2: 8bd8               mov      bx, ax
1ed4: c787a00e1c00       mov      word ptr [bx + 0xea0], 0x1c
1eda: 8bc6               mov      ax, si
1edc: ba2800             mov      dx, 0x28
1edf: f7ea               imul     dx
1ee1: 8bd8               mov      bx, ax
1ee3: c787a20e0000       mov      word ptr [bx + 0xea2], 0
1ee9: 8bc6               mov      ax, si
1eeb: ba2800             mov      dx, 0x28
1eee: f7ea               imul     dx
1ef0: 8bd8               mov      bx, ax
1ef2: c787a40e0000       mov      word ptr [bx + 0xea4], 0
1ef8: 8bc6               mov      ax, si
1efa: ba2800             mov      dx, 0x28
1efd: f7ea               imul     dx
1eff: 8bd8               mov      bx, ax
1f01: c787a60e0000       mov      word ptr [bx + 0xea6], 0
1f07: 8bc6               mov      ax, si
1f09: ba2800             mov      dx, 0x28
1f0c: f7ea               imul     dx
1f0e: 8bd8               mov      bx, ax
1f10: c787a80e0000       mov      word ptr [bx + 0xea8], 0
1f16: 8bc6               mov      ax, si
1f18: ba2800             mov      dx, 0x28
1f1b: f7ea               imul     dx
1f1d: 8bd8               mov      bx, ax
1f1f: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
1f25: 8bc6               mov      ax, si
1f27: ba2800             mov      dx, 0x28
1f2a: f7ea               imul     dx
1f2c: 8bd8               mov      bx, ax
1f2e: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
1f34: 8bc6               mov      ax, si
1f36: ba2800             mov      dx, 0x28
1f39: f7ea               imul     dx
1f3b: 8bd8               mov      bx, ax
1f3d: c787ae0e0000       mov      word ptr [bx + 0xeae], 0
1f43: 8bc6               mov      ax, si
1f45: ba2800             mov      dx, 0x28
1f48: f7ea               imul     dx
1f4a: 8bd8               mov      bx, ax
1f4c: c787b00e5400       mov      word ptr [bx + 0xeb0], 0x54
1f52: 8bc6               mov      ax, si
1f54: ba2800             mov      dx, 0x28
1f57: f7ea               imul     dx
1f59: 8bd8               mov      bx, ax
1f5b: c787b20e1202       mov      word ptr [bx + 0xeb2], 0x212
1f61: 8bc6               mov      ax, si
1f63: ba2800             mov      dx, 0x28
1f66: f7ea               imul     dx
1f68: 8bd8               mov      bx, ax
1f6a: c787b40e5400       mov      word ptr [bx + 0xeb4], 0x54
1f70: 8bc6               mov      ax, si
1f72: ba2800             mov      dx, 0x28
1f75: f7ea               imul     dx
1f77: 8bd8               mov      bx, ax
1f79: c787b60e0000       mov      word ptr [bx + 0xeb6], 0
1f7f: 8bc6               mov      ax, si
1f81: ba2800             mov      dx, 0x28
1f84: f7ea               imul     dx
1f86: 8bd8               mov      bx, ax
1f88: c787b80e0000       mov      word ptr [bx + 0xeb8], 0
1f8e: 8bc6               mov      ax, si
1f90: ba2800             mov      dx, 0x28
1f93: f7ea               imul     dx
1f95: 8bd8               mov      bx, ax
1f97: c787ba0e0000       mov      word ptr [bx + 0xeba], 0
1f9d: 8bc6               mov      ax, si
1f9f: ba2800             mov      dx, 0x28
1fa2: f7ea               imul     dx
1fa4: 8b16da12           mov      dx, word ptr [0x12da]
1fa8: 8bd8               mov      bx, ax
1faa: 8997bc0e           mov      word ptr [bx + 0xebc], dx
1fae: 8bc6               mov      ax, si
1fb0: ba2800             mov      dx, 0x28
1fb3: f7ea               imul     dx
1fb5: 8b16dc12           mov      dx, word ptr [0x12dc]
1fb9: 8bd8               mov      bx, ax
1fbb: 8997be0e           mov      word ptr [bx + 0xebe], dx
1fbf: 6a00               push     0
1fc1: e87830             call     0x503c
1fc4: 83c402             add      sp, 2
1fc7: 50                 push     ax
1fc8: e8432f             call     0x4f0e
1fcb: 83c402             add      sp, 2
1fce: be0100             mov      si, 1
1fd1: eb08               jmp      0x1fdb
1fd3: 56                 push     si
1fd4: e85614             call     0x342d
1fd7: 83c402             add      sp, 2
1fda: 46                 inc      si
1fdb: 83fe09             cmp      si, 9
1fde: 7cf3               jl       0x1fd3
1fe0: be0900             mov      si, 9
1fe3: e93601             jmp      0x211c
1fe6: 8bc6               mov      ax, si
1fe8: ba2800             mov      dx, 0x28
1feb: f7ea               imul     dx
1fed: 8bd8               mov      bx, ax
1fef: c787980e0300       mov      word ptr [bx + 0xe98], 3
1ff5: 8bc6               mov      ax, si
1ff7: ba2800             mov      dx, 0x28
1ffa: f7ea               imul     dx
1ffc: 8bd8               mov      bx, ax
1ffe: c7879a0edf01       mov      word ptr [bx + 0xe9a], 0x1df
2004: 8bc6               mov      ax, si
2006: ba2800             mov      dx, 0x28
2009: f7ea               imul     dx
200b: 8bd8               mov      bx, ax
200d: c7879c0e1300       mov      word ptr [bx + 0xe9c], 0x13
2013: 8bc6               mov      ax, si
2015: ba2800             mov      dx, 0x28
2018: f7ea               imul     dx
201a: 8bd8               mov      bx, ax
201c: c7879e0e0500       mov      word ptr [bx + 0xe9e], 5
2022: 8bc6               mov      ax, si
2024: ba2800             mov      dx, 0x28
2027: f7ea               imul     dx
2029: 8bd8               mov      bx, ax
202b: c787a00e0b00       mov      word ptr [bx + 0xea0], 0xb
2031: 8bc6               mov      ax, si
2033: ba2800             mov      dx, 0x28
2036: f7ea               imul     dx
2038: 8bd8               mov      bx, ax
203a: c787a20e0000       mov      word ptr [bx + 0xea2], 0
2040: 8bc6               mov      ax, si
2042: ba2800             mov      dx, 0x28
2045: f7ea               imul     dx
2047: 8bd8               mov      bx, ax
2049: c787a40e0000       mov      word ptr [bx + 0xea4], 0
204f: 8bc6               mov      ax, si
2051: ba2800             mov      dx, 0x28
2054: f7ea               imul     dx
2056: 8bd8               mov      bx, ax
2058: c787a60e0000       mov      word ptr [bx + 0xea6], 0
205e: 8bc6               mov      ax, si
2060: ba2800             mov      dx, 0x28
2063: f7ea               imul     dx
2065: 8bd8               mov      bx, ax
2067: c787a80e0000       mov      word ptr [bx + 0xea8], 0
206d: 8bc6               mov      ax, si
206f: ba2800             mov      dx, 0x28
2072: f7ea               imul     dx
2074: 8bd8               mov      bx, ax
2076: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
207c: 8bc6               mov      ax, si
207e: ba2800             mov      dx, 0x28
2081: f7ea               imul     dx
2083: 8bd8               mov      bx, ax
2085: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
208b: 8bc6               mov      ax, si
208d: ba2800             mov      dx, 0x28
2090: f7ea               imul     dx
2092: 8bd8               mov      bx, ax
2094: c787ae0e0000       mov      word ptr [bx + 0xeae], 0
209a: 8bc6               mov      ax, si
209c: ba2800             mov      dx, 0x28
209f: f7ea               imul     dx
20a1: 8bd8               mov      bx, ax
20a3: c787b00e6d00       mov      word ptr [bx + 0xeb0], 0x6d
20a9: 8bc6               mov      ax, si
20ab: ba2800             mov      dx, 0x28
20ae: f7ea               imul     dx
20b0: 8bd8               mov      bx, ax
20b2: c787b20e0000       mov      word ptr [bx + 0xeb2], 0
20b8: 8bc6               mov      ax, si
20ba: ba2800             mov      dx, 0x28
20bd: f7ea               imul     dx
20bf: 8b16920e           mov      dx, word ptr [0xe92]
20c3: 83c2f5             add      dx, -0xb
20c6: 8bd8               mov      bx, ax
20c8: 8997b40e           mov      word ptr [bx + 0xeb4], dx
20cc: 8bc6               mov      ax, si
20ce: ba2800             mov      dx, 0x28
20d1: f7ea               imul     dx
20d3: 8bd8               mov      bx, ax
20d5: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
20db: 8bc6               mov      ax, si
20dd: ba2800             mov      dx, 0x28
20e0: f7ea               imul     dx
20e2: 8bd8               mov      bx, ax
20e4: c787b80e0000       mov      word ptr [bx + 0xeb8], 0
20ea: 8bc6               mov      ax, si
20ec: ba2800             mov      dx, 0x28
20ef: f7ea               imul     dx
20f1: 8bd8               mov      bx, ax
20f3: c787ba0e0000       mov      word ptr [bx + 0xeba], 0
20f9: 8bc6               mov      ax, si
20fb: ba2800             mov      dx, 0x28
20fe: f7ea               imul     dx
2100: 8b160a13           mov      dx, word ptr [0x130a]
2104: 8bd8               mov      bx, ax
2106: 8997bc0e           mov      word ptr [bx + 0xebc], dx
210a: 8bc6               mov      ax, si
210c: ba2800             mov      dx, 0x28
210f: f7ea               imul     dx
2111: 8b160c13           mov      dx, word ptr [0x130c]
2115: 8bd8               mov      bx, ax
2117: 8997be0e           mov      word ptr [bx + 0xebe], dx
211b: 46                 inc      si
211c: 83fe11             cmp      si, 0x11
211f: 7d03               jge      0x2124
2121: e9c2fe             jmp      0x1fe6
2124: be1100             mov      si, 0x11
2127: e93101             jmp      0x225b
212a: 8bc6               mov      ax, si
212c: ba2800             mov      dx, 0x28
212f: f7ea               imul     dx
2131: 8bd8               mov      bx, ax
2133: c787980e0400       mov      word ptr [bx + 0xe98], 4
2139: 8bc6               mov      ax, si
213b: ba2800             mov      dx, 0x28
213e: f7ea               imul     dx
2140: 8bd8               mov      bx, ax
2142: c7879a0edf01       mov      word ptr [bx + 0xe9a], 0x1df
2148: 8bc6               mov      ax, si
214a: ba2800             mov      dx, 0x28
214d: f7ea               imul     dx
214f: 8bd8               mov      bx, ax
2151: c7879c0e1300       mov      word ptr [bx + 0xe9c], 0x13
2157: 8bc6               mov      ax, si
2159: ba2800             mov      dx, 0x28
215c: f7ea               imul     dx
215e: 8bd8               mov      bx, ax
2160: c7879e0e0500       mov      word ptr [bx + 0xe9e], 5
2166: 8bc6               mov      ax, si
2168: ba2800             mov      dx, 0x28
216b: f7ea               imul     dx
216d: 8bd8               mov      bx, ax
216f: c787a00e0700       mov      word ptr [bx + 0xea0], 7
2175: 8bc6               mov      ax, si
2177: ba2800             mov      dx, 0x28
217a: f7ea               imul     dx
217c: 8bd8               mov      bx, ax
217e: c787a20e0000       mov      word ptr [bx + 0xea2], 0
2184: 8bc6               mov      ax, si
2186: ba2800             mov      dx, 0x28
2189: f7ea               imul     dx
218b: 8bd8               mov      bx, ax
218d: c787a40e0000       mov      word ptr [bx + 0xea4], 0
2193: 8bc6               mov      ax, si
2195: ba2800             mov      dx, 0x28
2198: f7ea               imul     dx
219a: 8bd8               mov      bx, ax
219c: c787a60e0000       mov      word ptr [bx + 0xea6], 0
21a2: 8bc6               mov      ax, si
21a4: ba2800             mov      dx, 0x28
21a7: f7ea               imul     dx
21a9: 8bd8               mov      bx, ax
21ab: c787a80e0000       mov      word ptr [bx + 0xea8], 0
21b1: 8bc6               mov      ax, si
21b3: ba2800             mov      dx, 0x28
21b6: f7ea               imul     dx
21b8: 8bd8               mov      bx, ax
21ba: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
21c0: 8bc6               mov      ax, si
21c2: ba2800             mov      dx, 0x28
21c5: f7ea               imul     dx
21c7: 8bd8               mov      bx, ax
21c9: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
21cf: 8bc6               mov      ax, si
21d1: ba2800             mov      dx, 0x28
21d4: f7ea               imul     dx
21d6: 8bd8               mov      bx, ax
21d8: c787ae0e0000       mov      word ptr [bx + 0xeae], 0
21de: 8bc6               mov      ax, si
21e0: ba2800             mov      dx, 0x28
21e3: f7ea               imul     dx
21e5: 8bd8               mov      bx, ax
21e7: c787b00e6d00       mov      word ptr [bx + 0xeb0], 0x6d
21ed: 8bc6               mov      ax, si
21ef: ba2800             mov      dx, 0x28
21f2: f7ea               imul     dx
21f4: 8bd8               mov      bx, ax
21f6: c787b20e0000       mov      word ptr [bx + 0xeb2], 0
21fc: 8bc6               mov      ax, si
21fe: ba2800             mov      dx, 0x28
2201: f7ea               imul     dx
2203: 8bd8               mov      bx, ax
2205: c787b40e0000       mov      word ptr [bx + 0xeb4], 0
220b: 8bc6               mov      ax, si
220d: ba2800             mov      dx, 0x28
2210: f7ea               imul     dx
2212: 8bd8               mov      bx, ax
2214: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
221a: 8bc6               mov      ax, si
221c: ba2800             mov      dx, 0x28
221f: f7ea               imul     dx
2221: 8bd8               mov      bx, ax
2223: c787b80e0000       mov      word ptr [bx + 0xeb8], 0
2229: 8bc6               mov      ax, si
222b: ba2800             mov      dx, 0x28
222e: f7ea               imul     dx
2230: 8bd8               mov      bx, ax
2232: c787ba0e0000       mov      word ptr [bx + 0xeba], 0
2238: 8bc6               mov      ax, si
223a: ba2800             mov      dx, 0x28
223d: f7ea               imul     dx
223f: 8b160a13           mov      dx, word ptr [0x130a]
2243: 8bd8               mov      bx, ax
2245: 8997bc0e           mov      word ptr [bx + 0xebc], dx
2249: 8bc6               mov      ax, si
224b: ba2800             mov      dx, 0x28
224e: f7ea               imul     dx
2250: 8b160c13           mov      dx, word ptr [0x130c]
2254: 8bd8               mov      bx, ax
2256: 8997be0e           mov      word ptr [bx + 0xebe], dx
225a: 46                 inc      si
225b: 83fe1b             cmp      si, 0x1b
225e: 7d03               jge      0x2263
2260: e9c7fe             jmp      0x212a
2263: 5e                 pop      si
2264: c3                 ret

submarine_update
2265: 55                 push     bp
2266: 8bec               mov      bp, sp
2268: 56                 push     si
2269: 57                 push     di
226a: 8b7604             mov      si, word ptr [bp + 4]
226d: 8bc6               mov      ax, si
226f: ba2800             mov      dx, 0x28
2272: f7ea               imul     dx
2274: 8bd8               mov      bx, ax
2276: 83bf9c0e0c         cmp      word ptr [bx + 0xe9c], 0xc
227b: 7503               jne      0x2280
227d: e90204             jmp      0x2682
2280: 833e5c0200         cmp      word ptr [0x25c], 0
2285: 7503               jne      0x228a
2287: e92f01             jmp      0x23b9
228a: 8bc6               mov      ax, si
228c: ba2800             mov      dx, 0x28
228f: f7ea               imul     dx
2291: 8bd8               mov      bx, ax
2293: 83bfa80e00         cmp      word ptr [bx + 0xea8], 0
2298: 7e03               jle      0x229d
229a: e91c01             jmp      0x23b9
229d: bf1100             mov      di, 0x11
22a0: e90e01             jmp      0x23b1
22a3: 8bc7               mov      ax, di
22a5: ba2800             mov      dx, 0x28
22a8: f7ea               imul     dx
22aa: 8bd8               mov      bx, ax
22ac: 83bf9c0e13         cmp      word ptr [bx + 0xe9c], 0x13
22b1: 7403               je       0x22b6
22b3: e9fa00             jmp      0x23b0
22b6: 8bc7               mov      ax, di
22b8: ba2800             mov      dx, 0x28
22bb: f7ea               imul     dx
22bd: 8bd8               mov      bx, ax
22bf: 83bf980e04         cmp      word ptr [bx + 0xe98], 4
22c4: 7403               je       0x22c9
22c6: e9e700             jmp      0x23b0
22c9: a19a0e             mov      ax, word ptr [0xe9a]
22cc: 053700             add      ax, 0x37
22cf: 50                 push     ax
22d0: 8bc6               mov      ax, si
22d2: ba2800             mov      dx, 0x28
22d5: f7ea               imul     dx
22d7: 8bd8               mov      bx, ax
22d9: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
22dd: 052000             add      ax, 0x20
22e0: 5a                 pop      dx
22e1: 2bc2               sub      ax, dx
22e3: 99                 cdq
22e4: 33c2               xor      ax, dx
22e6: 2bc2               sub      ax, dx
22e8: 3d3700             cmp      ax, 0x37
22eb: 7c20               jl       0x230d
22ed: 6a00               push     0
22ef: 680080             push     0x8000
22f2: e82a2c             call     0x4f1f
22f5: 99                 cdq
22f6: 50                 push     ax
22f7: a1880e             mov      ax, word ptr [0xe88]
22fa: 52                 push     dx
22fb: 99                 cdq
22fc: 59                 pop      cx
22fd: 5b                 pop      bx
22fe: e8da2b             call     0x4edb
2301: 52                 push     dx
2302: 50                 push     ax
2303: e8062a             call     0x4d0c
2306: 0bc0               or       ax, ax
2308: 7403               je       0x230d
230a: e9ac00             jmp      0x23b9
230d: 8bc7               mov      ax, di
230f: ba2800             mov      dx, 0x28
2312: f7ea               imul     dx
2314: 8bd8               mov      bx, ax
2316: c787980e0400       mov      word ptr [bx + 0xe98], 4
231c: 8bc6               mov      ax, si
231e: ba2800             mov      dx, 0x28
2321: f7ea               imul     dx
2323: 8bd8               mov      bx, ax
2325: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
2329: 052000             add      ax, 0x20
232c: 50                 push     ax
232d: 8bc7               mov      ax, di
232f: ba2800             mov      dx, 0x28
2332: f7ea               imul     dx
2334: 8bd8               mov      bx, ax
2336: 58                 pop      ax
2337: 89879a0e           mov      word ptr [bx + 0xe9a], ax
233b: 8bc6               mov      ax, si
233d: ba2800             mov      dx, 0x28
2340: f7ea               imul     dx
2342: 8bd8               mov      bx, ax
2344: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
2348: 50                 push     ax
2349: 8bc7               mov      ax, di
234b: ba2800             mov      dx, 0x28
234e: f7ea               imul     dx
2350: 8bd8               mov      bx, ax
2352: 58                 pop      ax
2353: 89879c0e           mov      word ptr [bx + 0xe9c], ax
2357: 8bc7               mov      ax, di
2359: ba2800             mov      dx, 0x28
235c: f7ea               imul     dx
235e: 8bd8               mov      bx, ax
2360: c787ac0efeff       mov      word ptr [bx + 0xeac], 0xfffe
2366: 8bc7               mov      ax, di
2368: ba2800             mov      dx, 0x28
236b: f7ea               imul     dx
236d: 8bd8               mov      bx, ax
236f: c787b60e1a00       mov      word ptr [bx + 0xeb6], 0x1a
2375: 8bc7               mov      ax, di
2377: ba2800             mov      dx, 0x28
237a: f7ea               imul     dx
237c: 8b160e13           mov      dx, word ptr [0x130e]
2380: 8bd8               mov      bx, ax
2382: 8997bc0e           mov      word ptr [bx + 0xebc], dx
2386: 8bc7               mov      ax, di
2388: ba2800             mov      dx, 0x28
238b: f7ea               imul     dx
238d: 8b161013           mov      dx, word ptr [0x1310]
2391: 8bd8               mov      bx, ax
2393: 8997be0e           mov      word ptr [bx + 0xebe], dx
2397: ff0e5c02           dec      word ptr [0x25c]
239b: 8bc6               mov      ax, si
239d: ba2800             mov      dx, 0x28
23a0: f7ea               imul     dx
23a2: 8b168a0e           mov      dx, word ptr [0xe8a]
23a6: 8bd8               mov      bx, ax
23a8: 8997a80e           mov      word ptr [bx + 0xea8], dx
23ac: eb0b               jmp      0x23b9
23ae: eb09               jmp      0x23b9
23b0: 47                 inc      di
23b1: 83ff1b             cmp      di, 0x1b
23b4: 7d03               jge      0x23b9
23b6: e9eafe             jmp      0x22a3
23b9: 8bc6               mov      ax, si
23bb: ba2800             mov      dx, 0x28
23be: f7ea               imul     dx
23c0: 8bd8               mov      bx, ax
23c2: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
23c6: 50                 push     ax
23c7: 8bc6               mov      ax, si
23c9: ba2800             mov      dx, 0x28
23cc: f7ea               imul     dx
23ce: 8bd8               mov      bx, ax
23d0: 58                 pop      ax
23d1: 3b87b20e           cmp      ax, word ptr [bx + 0xeb2]
23d5: 7d03               jge      0x23da
23d7: e92f01             jmp      0x2509
23da: 8bc6               mov      ax, si
23dc: ba2800             mov      dx, 0x28
23df: f7ea               imul     dx
23e1: 8bd8               mov      bx, ax
23e3: 83bfb60e02         cmp      word ptr [bx + 0xeb6], 2
23e8: 7538               jne      0x2422
23ea: 8bc6               mov      ax, si
23ec: ba2800             mov      dx, 0x28
23ef: f7ea               imul     dx
23f1: 8bd8               mov      bx, ax
23f3: 8b87a20e           mov      ax, word ptr [bx + 0xea2]
23f7: 50                 push     ax
23f8: 8bc6               mov      ax, si
23fa: ba2800             mov      dx, 0x28
23fd: f7ea               imul     dx
23ff: 8bd8               mov      bx, ax
2401: 58                 pop      ax
2402: 8987ba0e           mov      word ptr [bx + 0xeba], ax
2406: 8bc6               mov      ax, si
2408: ba2800             mov      dx, 0x28
240b: f7ea               imul     dx
240d: 8bd8               mov      bx, ax
240f: 8b87b80e           mov      ax, word ptr [bx + 0xeb8]
2413: 50                 push     ax
2414: 8bc6               mov      ax, si
2416: ba2800             mov      dx, 0x28
2419: f7ea               imul     dx
241b: 8bd8               mov      bx, ax
241d: 58                 pop      ax
241e: 8987a20e           mov      word ptr [bx + 0xea2], ax
2422: 8bc6               mov      ax, si
2424: ba2800             mov      dx, 0x28
2427: f7ea               imul     dx
2429: 8bd8               mov      bx, ax
242b: 83bfb60e0b         cmp      word ptr [bx + 0xeb6], 0xb
2430: 7d6a               jge      0x249c
2432: 8bc6               mov      ax, si
2434: ba2800             mov      dx, 0x28
2437: f7ea               imul     dx
2439: 8bd8               mov      bx, ax
243b: 53                 push     bx
243c: 8b9fb60e           mov      bx, word ptr [bx + 0xeb6]
2440: 8bc3               mov      ax, bx
2442: 5b                 pop      bx
2443: ff87b60e           inc      word ptr [bx + 0xeb6]
2447: d1e0               shl      ax, 1
2449: 8bd8               mov      bx, ax
244b: 8b87da12           mov      ax, word ptr [bx + 0x12da]
244f: 50                 push     ax
2450: 8bc6               mov      ax, si
2452: ba2800             mov      dx, 0x28
2455: f7ea               imul     dx
2457: 8bd8               mov      bx, ax
2459: 58                 pop      ax
245a: 8987bc0e           mov      word ptr [bx + 0xebc], ax
245e: 8bc6               mov      ax, si
2460: ba2800             mov      dx, 0x28
2463: f7ea               imul     dx
2465: 8bd8               mov      bx, ax
2467: 53                 push     bx
2468: 8b9fb60e           mov      bx, word ptr [bx + 0xeb6]
246c: 8bc3               mov      ax, bx
246e: 5b                 pop      bx
246f: ff87b60e           inc      word ptr [bx + 0xeb6]
2473: d1e0               shl      ax, 1
2475: 8bd8               mov      bx, ax
2477: 8b87da12           mov      ax, word ptr [bx + 0x12da]
247b: 50                 push     ax
247c: 8bc6               mov      ax, si
247e: ba2800             mov      dx, 0x28
2481: f7ea               imul     dx
2483: 8bd8               mov      bx, ax
2485: 58                 pop      ax
2486: 8987be0e           mov      word ptr [bx + 0xebe], ax
248a: 8bc6               mov      ax, si
248c: ba2800             mov      dx, 0x28
248f: f7ea               imul     dx
2491: 8bd8               mov      bx, ax
2493: c787a60e0000       mov      word ptr [bx + 0xea6], 0
2499: e9e601             jmp      0x2682
249c: 8bc6               mov      ax, si
249e: ba2800             mov      dx, 0x28
24a1: f7ea               imul     dx
24a3: 8bd8               mov      bx, ax
24a5: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
24a9: 99                 cdq
24aa: 33c2               xor      ax, dx
24ac: 2bc2               sub      ax, dx
24ae: f7d8               neg      ax
24b0: 50                 push     ax
24b1: 8bc6               mov      ax, si
24b3: ba2800             mov      dx, 0x28
24b6: f7ea               imul     dx
24b8: 8bd8               mov      bx, ax
24ba: 58                 pop      ax
24bb: 8987aa0e           mov      word ptr [bx + 0xeaa], ax
24bf: 8bc6               mov      ax, si
24c1: ba2800             mov      dx, 0x28
24c4: f7ea               imul     dx
24c6: 8bd8               mov      bx, ax
24c8: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
24cc: 50                 push     ax
24cd: 8bc6               mov      ax, si
24cf: ba2800             mov      dx, 0x28
24d2: f7ea               imul     dx
24d4: 8bd8               mov      bx, ax
24d6: 58                 pop      ax
24d7: 01879a0e           add      word ptr [bx + 0xe9a], ax
24db: 8bc6               mov      ax, si
24dd: ba2800             mov      dx, 0x28
24e0: f7ea               imul     dx
24e2: 8bd8               mov      bx, ax
24e4: c787a60e0000       mov      word ptr [bx + 0xea6], 0
24ea: 8bc6               mov      ax, si
24ec: ba2800             mov      dx, 0x28
24ef: f7ea               imul     dx
24f1: 8bd8               mov      bx, ax
24f3: 8b87ba0e           mov      ax, word ptr [bx + 0xeba]
24f7: 50                 push     ax
24f8: 8bc6               mov      ax, si
24fa: ba2800             mov      dx, 0x28
24fd: f7ea               imul     dx
24ff: 8bd8               mov      bx, ax
2501: 58                 pop      ax
2502: 8987a20e           mov      word ptr [bx + 0xea2], ax
2506: e97901             jmp      0x2682
2509: 8bc6               mov      ax, si
250b: ba2800             mov      dx, 0x28
250e: f7ea               imul     dx
2510: 8bd8               mov      bx, ax
2512: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
2516: 50                 push     ax
2517: 8bc6               mov      ax, si
2519: ba2800             mov      dx, 0x28
251c: f7ea               imul     dx
251e: 8bd8               mov      bx, ax
2520: 58                 pop      ax
2521: 3b87ae0e           cmp      ax, word ptr [bx + 0xeae]
2525: 7e03               jle      0x252a
2527: e92001             jmp      0x264a
252a: 8bc6               mov      ax, si
252c: ba2800             mov      dx, 0x28
252f: f7ea               imul     dx
2531: 8bd8               mov      bx, ax
2533: 83bfb60e0c         cmp      word ptr [bx + 0xeb6], 0xc
2538: 7538               jne      0x2572
253a: 8bc6               mov      ax, si
253c: ba2800             mov      dx, 0x28
253f: f7ea               imul     dx
2541: 8bd8               mov      bx, ax
2543: 8b87a20e           mov      ax, word ptr [bx + 0xea2]
2547: 50                 push     ax
2548: 8bc6               mov      ax, si
254a: ba2800             mov      dx, 0x28
254d: f7ea               imul     dx
254f: 8bd8               mov      bx, ax
2551: 58                 pop      ax
2552: 8987ba0e           mov      word ptr [bx + 0xeba], ax
2556: 8bc6               mov      ax, si
2558: ba2800             mov      dx, 0x28
255b: f7ea               imul     dx
255d: 8bd8               mov      bx, ax
255f: 8b87b80e           mov      ax, word ptr [bx + 0xeb8]
2563: 50                 push     ax
2564: 8bc6               mov      ax, si
2566: ba2800             mov      dx, 0x28
2569: f7ea               imul     dx
256b: 8bd8               mov      bx, ax
256d: 58                 pop      ax
256e: 8987a20e           mov      word ptr [bx + 0xea2], ax
2572: 8bc6               mov      ax, si
2574: ba2800             mov      dx, 0x28
2577: f7ea               imul     dx
2579: 8bd8               mov      bx, ax
257b: 83bfb60e03         cmp      word ptr [bx + 0xeb6], 3
2580: 7e5e               jle      0x25e0
2582: 8bc6               mov      ax, si
2584: ba2800             mov      dx, 0x28
2587: f7ea               imul     dx
2589: 8bd8               mov      bx, ax
258b: ff8fb60e           dec      word ptr [bx + 0xeb6]
258f: 8b9fb60e           mov      bx, word ptr [bx + 0xeb6]
2593: d1e3               shl      bx, 1
2595: 8b87da12           mov      ax, word ptr [bx + 0x12da]
2599: 50                 push     ax
259a: 8bc6               mov      ax, si
259c: ba2800             mov      dx, 0x28
259f: f7ea               imul     dx
25a1: 8bd8               mov      bx, ax
25a3: 58                 pop      ax
25a4: 8987be0e           mov      word ptr [bx + 0xebe], ax
25a8: 8bc6               mov      ax, si
25aa: ba2800             mov      dx, 0x28
25ad: f7ea               imul     dx
25af: 8bd8               mov      bx, ax
25b1: ff8fb60e           dec      word ptr [bx + 0xeb6]
25b5: 8b9fb60e           mov      bx, word ptr [bx + 0xeb6]
25b9: d1e3               shl      bx, 1
25bb: 8b87da12           mov      ax, word ptr [bx + 0x12da]
25bf: 50                 push     ax
25c0: 8bc6               mov      ax, si
25c2: ba2800             mov      dx, 0x28
25c5: f7ea               imul     dx
25c7: 8bd8               mov      bx, ax
25c9: 58                 pop      ax
25ca: 8987bc0e           mov      word ptr [bx + 0xebc], ax
25ce: 8bc6               mov      ax, si
25d0: ba2800             mov      dx, 0x28
25d3: f7ea               imul     dx
25d5: 8bd8               mov      bx, ax
25d7: c787a60e0000       mov      word ptr [bx + 0xea6], 0
25dd: e9a200             jmp      0x2682
25e0: 8bc6               mov      ax, si
25e2: ba2800             mov      dx, 0x28
25e5: f7ea               imul     dx
25e7: 8bd8               mov      bx, ax
25e9: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
25ed: 99                 cdq
25ee: 33c2               xor      ax, dx
25f0: 2bc2               sub      ax, dx
25f2: 50                 push     ax
25f3: 8bc6               mov      ax, si
25f5: ba2800             mov      dx, 0x28
25f8: f7ea               imul     dx
25fa: 8bd8               mov      bx, ax
25fc: 58                 pop      ax
25fd: 8987aa0e           mov      word ptr [bx + 0xeaa], ax
2601: 8bc6               mov      ax, si
2603: ba2800             mov      dx, 0x28
2606: f7ea               imul     dx
2608: 8bd8               mov      bx, ax
260a: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
260e: 50                 push     ax
260f: 8bc6               mov      ax, si
2611: ba2800             mov      dx, 0x28
2614: f7ea               imul     dx
2616: 8bd8               mov      bx, ax
2618: 58                 pop      ax
2619: 01879a0e           add      word ptr [bx + 0xe9a], ax
261d: 8bc6               mov      ax, si
261f: ba2800             mov      dx, 0x28
2622: f7ea               imul     dx
2624: 8bd8               mov      bx, ax
2626: c787a60e0000       mov      word ptr [bx + 0xea6], 0
262c: 8bc6               mov      ax, si
262e: ba2800             mov      dx, 0x28
2631: f7ea               imul     dx
2633: 8bd8               mov      bx, ax
2635: 8b87ba0e           mov      ax, word ptr [bx + 0xeba]
2639: 50                 push     ax
263a: 8bc6               mov      ax, si
263c: ba2800             mov      dx, 0x28
263f: f7ea               imul     dx
2641: 8bd8               mov      bx, ax
2643: 58                 pop      ax
2644: 8987a20e           mov      word ptr [bx + 0xea2], ax
2648: eb38               jmp      0x2682
264a: 8bc6               mov      ax, si
264c: ba2800             mov      dx, 0x28
264f: f7ea               imul     dx
2651: 8bd8               mov      bx, ax
2653: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
2657: 50                 push     ax
2658: 8bc6               mov      ax, si
265a: ba2800             mov      dx, 0x28
265d: f7ea               imul     dx
265f: 8bd8               mov      bx, ax
2661: 58                 pop      ax
2662: 01879a0e           add      word ptr [bx + 0xe9a], ax
2666: 8bc6               mov      ax, si
2668: ba2800             mov      dx, 0x28
266b: f7ea               imul     dx
266d: 8bd8               mov      bx, ax
266f: c787a60e0000       mov      word ptr [bx + 0xea6], 0
2675: 8bc6               mov      ax, si
2677: ba2800             mov      dx, 0x28
267a: f7ea               imul     dx
267c: 8bd8               mov      bx, ax
267e: ff8fa80e           dec      word ptr [bx + 0xea8]
2682: 5f                 pop      di
2683: 5e                 pop      si
2684: 5d                 pop      bp
2685: c3                 ret

boat_update
2686: 55                 push     bp
2687: 8bec               mov      bp, sp
2689: 56                 push     si
268a: 8b7604             mov      si, word ptr [bp + 4]
268d: 8bc6               mov      ax, si
268f: ba2800             mov      dx, 0x28
2692: f7ea               imul     dx
2694: 8bd8               mov      bx, ax
2696: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
269a: 50                 push     ax
269b: 8bc6               mov      ax, si
269d: ba2800             mov      dx, 0x28
26a0: f7ea               imul     dx
26a2: 8bd8               mov      bx, ax
26a4: 58                 pop      ax
26a5: 01879a0e           add      word ptr [bx + 0xe9a], ax
26a9: 8bc6               mov      ax, si
26ab: ba2800             mov      dx, 0x28
26ae: f7ea               imul     dx
26b0: 8bd8               mov      bx, ax
26b2: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
26b6: 50                 push     ax
26b7: 8bc6               mov      ax, si
26b9: ba2800             mov      dx, 0x28
26bc: f7ea               imul     dx
26be: 8bd8               mov      bx, ax
26c0: 58                 pop      ax
26c1: 3b87b20e           cmp      ax, word ptr [bx + 0xeb2]
26c5: 7c2d               jl       0x26f4
26c7: 8bc6               mov      ax, si
26c9: ba2800             mov      dx, 0x28
26cc: f7ea               imul     dx
26ce: 8bd8               mov      bx, ax
26d0: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
26d6: 8bc6               mov      ax, si
26d8: ba2800             mov      dx, 0x28
26db: f7ea               imul     dx
26dd: 8bd8               mov      bx, ax
26df: 8b87b20e           mov      ax, word ptr [bx + 0xeb2]
26e3: 50                 push     ax
26e4: 8bc6               mov      ax, si
26e6: ba2800             mov      dx, 0x28
26e9: f7ea               imul     dx
26eb: 8bd8               mov      bx, ax
26ed: 58                 pop      ax
26ee: 89879a0e           mov      word ptr [bx + 0xe9a], ax
26f2: eb49               jmp      0x273d
26f4: 8bc6               mov      ax, si
26f6: ba2800             mov      dx, 0x28
26f9: f7ea               imul     dx
26fb: 8bd8               mov      bx, ax
26fd: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
2701: 50                 push     ax
2702: 8bc6               mov      ax, si
2704: ba2800             mov      dx, 0x28
2707: f7ea               imul     dx
2709: 8bd8               mov      bx, ax
270b: 58                 pop      ax
270c: 3b87ae0e           cmp      ax, word ptr [bx + 0xeae]
2710: 7f2b               jg       0x273d
2712: 8bc6               mov      ax, si
2714: ba2800             mov      dx, 0x28
2717: f7ea               imul     dx
2719: 8bd8               mov      bx, ax
271b: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
2721: 8bc6               mov      ax, si
2723: ba2800             mov      dx, 0x28
2726: f7ea               imul     dx
2728: 8bd8               mov      bx, ax
272a: 8b87ae0e           mov      ax, word ptr [bx + 0xeae]
272e: 50                 push     ax
272f: 8bc6               mov      ax, si
2731: ba2800             mov      dx, 0x28
2734: f7ea               imul     dx
2736: 8bd8               mov      bx, ax
2738: 58                 pop      ax
2739: 89879a0e           mov      word ptr [bx + 0xe9a], ax
273d: 5e                 pop      si
273e: 5d                 pop      bp
273f: c3                 ret

bomb_update
2740: 55                 push     bp
2741: 8bec               mov      bp, sp
2743: 56                 push     si
2744: 57                 push     di
2745: 8b7604             mov      si, word ptr [bp + 4]
2748: 8bc6               mov      ax, si
274a: ba2800             mov      dx, 0x28
274d: f7ea               imul     dx
274f: 8bd8               mov      bx, ax
2751: 8b87ac0e           mov      ax, word ptr [bx + 0xeac]
2755: 50                 push     ax
2756: 8bc6               mov      ax, si
2758: ba2800             mov      dx, 0x28
275b: f7ea               imul     dx
275d: 8bd8               mov      bx, ax
275f: 58                 pop      ax
2760: 01879c0e           add      word ptr [bx + 0xe9c], ax
2764: 8bc6               mov      ax, si
2766: ba2800             mov      dx, 0x28
2769: f7ea               imul     dx
276b: 8bd8               mov      bx, ax
276d: 83bfb60e18         cmp      word ptr [bx + 0xeb6], 0x18
2772: 7503               jne      0x2777
2774: e90b03             jmp      0x2a82
2777: 8bc6               mov      ax, si
2779: ba2800             mov      dx, 0x28
277c: f7ea               imul     dx
277e: 8bd8               mov      bx, ax
2780: 83bfb60e11         cmp      word ptr [bx + 0xeb6], 0x11
2785: 7d4e               jge      0x27d5
2787: 8bc6               mov      ax, si
2789: ba2800             mov      dx, 0x28
278c: f7ea               imul     dx
278e: 8bd8               mov      bx, ax
2790: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
2794: ff87b60e           inc      word ptr [bx + 0xeb6]
2798: d1e7               shl      di, 1
279a: 8b85da12           mov      ax, word ptr [di + 0x12da]
279e: 50                 push     ax
279f: 8bc6               mov      ax, si
27a1: ba2800             mov      dx, 0x28
27a4: f7ea               imul     dx
27a6: 8bd8               mov      bx, ax
27a8: 58                 pop      ax
27a9: 8987bc0e           mov      word ptr [bx + 0xebc], ax
27ad: 8bc6               mov      ax, si
27af: ba2800             mov      dx, 0x28
27b2: f7ea               imul     dx
27b4: 8bd8               mov      bx, ax
27b6: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
27ba: ff87b60e           inc      word ptr [bx + 0xeb6]
27be: d1e7               shl      di, 1
27c0: 8b85da12           mov      ax, word ptr [di + 0x12da]
27c4: 50                 push     ax
27c5: 8bc6               mov      ax, si
27c7: ba2800             mov      dx, 0x28
27ca: f7ea               imul     dx
27cc: 8bd8               mov      bx, ax
27ce: 58                 pop      ax
27cf: 8987be0e           mov      word ptr [bx + 0xebe], ax
27d3: eb31               jmp      0x2806
27d5: 8bc6               mov      ax, si
27d7: ba2800             mov      dx, 0x28
27da: f7ea               imul     dx
27dc: 8bd8               mov      bx, ax
27de: c787b60e0c00       mov      word ptr [bx + 0xeb6], 0xc
27e4: 8bc6               mov      ax, si
27e6: ba2800             mov      dx, 0x28
27e9: f7ea               imul     dx
27eb: 8b16f212           mov      dx, word ptr [0x12f2]
27ef: 8bd8               mov      bx, ax
27f1: 8997bc0e           mov      word ptr [bx + 0xebc], dx
27f5: 8bc6               mov      ax, si
27f7: ba2800             mov      dx, 0x28
27fa: f7ea               imul     dx
27fc: 8b16f412           mov      dx, word ptr [0x12f4]
2800: 8bd8               mov      bx, ax
2802: 8997be0e           mov      word ptr [bx + 0xebe], dx
2806: c7063e0e0100       mov      word ptr [0xe3e], 1
280c: e9a701             jmp      0x29b6
280f: 8bc6               mov      ax, si
2811: ba2800             mov      dx, 0x28
2814: f7ea               imul     dx
2816: 8bd8               mov      bx, ax
2818: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
281c: 50                 push     ax
281d: a13e0e             mov      ax, word ptr [0xe3e]
2820: ba2800             mov      dx, 0x28
2823: f7ea               imul     dx
2825: 8bd8               mov      bx, ax
2827: 58                 pop      ax
2828: 3b879a0e           cmp      ax, word ptr [bx + 0xe9a]
282c: 7f03               jg       0x2831
282e: e98101             jmp      0x29b2
2831: 8bc6               mov      ax, si
2833: ba2800             mov      dx, 0x28
2836: f7ea               imul     dx
2838: 50                 push     ax
2839: a13e0e             mov      ax, word ptr [0xe3e]
283c: ba2800             mov      dx, 0x28
283f: f7ea               imul     dx
2841: 8bd8               mov      bx, ax
2843: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
2847: 054000             add      ax, 0x40
284a: 5b                 pop      bx
284b: 39879a0e           cmp      word ptr [bx + 0xe9a], ax
284f: 7c03               jl       0x2854
2851: e95e01             jmp      0x29b2
2854: 8bc6               mov      ax, si
2856: ba2800             mov      dx, 0x28
2859: f7ea               imul     dx
285b: 8bd8               mov      bx, ax
285d: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
2861: 50                 push     ax
2862: a13e0e             mov      ax, word ptr [0xe3e]
2865: ba2800             mov      dx, 0x28
2868: f7ea               imul     dx
286a: 8bd8               mov      bx, ax
286c: 58                 pop      ax
286d: 3b879c0e           cmp      ax, word ptr [bx + 0xe9c]
2871: 7f03               jg       0x2876
2873: e93c01             jmp      0x29b2
2876: 8bc6               mov      ax, si
2878: ba2800             mov      dx, 0x28
287b: f7ea               imul     dx
287d: 50                 push     ax
287e: a13e0e             mov      ax, word ptr [0xe3e]
2881: ba2800             mov      dx, 0x28
2884: f7ea               imul     dx
2886: 8bd8               mov      bx, ax
2888: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
288c: 051400             add      ax, 0x14
288f: 5b                 pop      bx
2890: 39879c0e           cmp      word ptr [bx + 0xe9c], ax
2894: 7c03               jl       0x2899
2896: e91901             jmp      0x29b2
2899: a13e0e             mov      ax, word ptr [0xe3e]
289c: ba2800             mov      dx, 0x28
289f: f7ea               imul     dx
28a1: 8bd8               mov      bx, ax
28a3: 83bf980e02         cmp      word ptr [bx + 0xe98], 2
28a8: 7403               je       0x28ad
28aa: e90501             jmp      0x29b2
28ad: 6a01               push     1
28af: 68a400             push     0xa4
28b2: e82619             call     0x41db
28b5: 83c404             add      sp, 4
28b8: 8bc6               mov      ax, si
28ba: ba2800             mov      dx, 0x28
28bd: f7ea               imul     dx
28bf: 8bd8               mov      bx, ax
28c1: 8b87980e           mov      ax, word ptr [bx + 0xe98]
28c5: 50                 push     ax
28c6: 8bc6               mov      ax, si
28c8: ba2800             mov      dx, 0x28
28cb: f7ea               imul     dx
28cd: 8bd8               mov      bx, ax
28cf: 58                 pop      ax
28d0: 8987ba0e           mov      word ptr [bx + 0xeba], ax
28d4: 8bc6               mov      ax, si
28d6: ba2800             mov      dx, 0x28
28d9: f7ea               imul     dx
28db: 8bd8               mov      bx, ax
28dd: c787980e0500       mov      word ptr [bx + 0xe98], 5
28e3: 8bc6               mov      ax, si
28e5: ba2800             mov      dx, 0x28
28e8: f7ea               imul     dx
28ea: 8bd8               mov      bx, ax
28ec: 83af9a0e22         sub      word ptr [bx + 0xe9a], 0x22
28f1: 8bc6               mov      ax, si
28f3: ba2800             mov      dx, 0x28
28f6: f7ea               imul     dx
28f8: 8bd8               mov      bx, ax
28fa: 83af9c0e05         sub      word ptr [bx + 0xe9c], 5
28ff: 8bc6               mov      ax, si
2901: ba2800             mov      dx, 0x28
2904: f7ea               imul     dx
2906: 8bd8               mov      bx, ax
2908: c7879e0e4000       mov      word ptr [bx + 0xe9e], 0x40
290e: 8bc6               mov      ax, si
2910: ba2800             mov      dx, 0x28
2913: f7ea               imul     dx
2915: 8bd8               mov      bx, ax
2917: c787a00e1400       mov      word ptr [bx + 0xea0], 0x14
291d: 8bc6               mov      ax, si
291f: ba2800             mov      dx, 0x28
2922: f7ea               imul     dx
2924: 8bd8               mov      bx, ax
2926: c787b60e1200       mov      word ptr [bx + 0xeb6], 0x12
292c: 8bc6               mov      ax, si
292e: ba2800             mov      dx, 0x28
2931: f7ea               imul     dx
2933: 8b16fe12           mov      dx, word ptr [0x12fe]
2937: 8bd8               mov      bx, ax
2939: 8997bc0e           mov      word ptr [bx + 0xebc], dx
293d: 8bc6               mov      ax, si
293f: ba2800             mov      dx, 0x28
2942: f7ea               imul     dx
2944: 8b160013           mov      dx, word ptr [0x1300]
2948: 8bd8               mov      bx, ax
294a: 8997be0e           mov      word ptr [bx + 0xebe], dx
294e: a13e0e             mov      ax, word ptr [0xe3e]
2951: ba2800             mov      dx, 0x28
2954: f7ea               imul     dx
2956: 8bd8               mov      bx, ax
2958: 8b87980e           mov      ax, word ptr [bx + 0xe98]
295c: 50                 push     ax
295d: a13e0e             mov      ax, word ptr [0xe3e]
2960: ba2800             mov      dx, 0x28
2963: f7ea               imul     dx
2965: 8bd8               mov      bx, ax
2967: 58                 pop      ax
2968: 8987ba0e           mov      word ptr [bx + 0xeba], ax
296c: a13e0e             mov      ax, word ptr [0xe3e]
296f: ba2800             mov      dx, 0x28
2972: f7ea               imul     dx
2974: 8bd8               mov      bx, ax
2976: c787980e0500       mov      word ptr [bx + 0xe98], 5
297c: a13e0e             mov      ax, word ptr [0xe3e]
297f: ba2800             mov      dx, 0x28
2982: f7ea               imul     dx
2984: 8bd8               mov      bx, ax
2986: c787b60e1200       mov      word ptr [bx + 0xeb6], 0x12
298c: a13e0e             mov      ax, word ptr [0xe3e]
298f: ba2800             mov      dx, 0x28
2992: f7ea               imul     dx
2994: 8b16fe12           mov      dx, word ptr [0x12fe]
2998: 8bd8               mov      bx, ax
299a: 8997bc0e           mov      word ptr [bx + 0xebc], dx
299e: a13e0e             mov      ax, word ptr [0xe3e]
29a1: ba2800             mov      dx, 0x28
29a4: f7ea               imul     dx
29a6: 8b160013           mov      dx, word ptr [0x1300]
29aa: 8bd8               mov      bx, ax
29ac: 8997be0e           mov      word ptr [bx + 0xebe], dx
29b0: eb0e               jmp      0x29c0
29b2: ff063e0e           inc      word ptr [0xe3e]
29b6: 833e3e0e09         cmp      word ptr [0xe3e], 9
29bb: 7d03               jge      0x29c0
29bd: e94ffe             jmp      0x280f
29c0: 8bc6               mov      ax, si
29c2: ba2800             mov      dx, 0x28
29c5: f7ea               imul     dx
29c7: 8bd8               mov      bx, ax
29c9: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
29cd: 50                 push     ax
29ce: 8bc6               mov      ax, si
29d0: ba2800             mov      dx, 0x28
29d3: f7ea               imul     dx
29d5: 8bd8               mov      bx, ax
29d7: 58                 pop      ax
29d8: 3b87b40e           cmp      ax, word ptr [bx + 0xeb4]
29dc: 7d03               jge      0x29e1
29de: e9a100             jmp      0x2a82
29e1: 6a01               push     1
29e3: 68a400             push     0xa4
29e6: e8f217             call     0x41db
29e9: 83c404             add      sp, 4
29ec: 8bc6               mov      ax, si
29ee: ba2800             mov      dx, 0x28
29f1: f7ea               imul     dx
29f3: 8bd8               mov      bx, ax
29f5: 8b87980e           mov      ax, word ptr [bx + 0xe98]
29f9: 50                 push     ax
29fa: 8bc6               mov      ax, si
29fc: ba2800             mov      dx, 0x28
29ff: f7ea               imul     dx
2a01: 8bd8               mov      bx, ax
2a03: 58                 pop      ax
2a04: 8987ba0e           mov      word ptr [bx + 0xeba], ax
2a08: 8bc6               mov      ax, si
2a0a: ba2800             mov      dx, 0x28
2a0d: f7ea               imul     dx
2a0f: 8bd8               mov      bx, ax
2a11: c787980e0500       mov      word ptr [bx + 0xe98], 5
2a17: 8bc6               mov      ax, si
2a19: ba2800             mov      dx, 0x28
2a1c: f7ea               imul     dx
2a1e: 8bd8               mov      bx, ax
2a20: 83af9a0e22         sub      word ptr [bx + 0xe9a], 0x22
2a25: 8bc6               mov      ax, si
2a27: ba2800             mov      dx, 0x28
2a2a: f7ea               imul     dx
2a2c: 8bd8               mov      bx, ax
2a2e: 83af9c0e05         sub      word ptr [bx + 0xe9c], 5
2a33: 8bc6               mov      ax, si
2a35: ba2800             mov      dx, 0x28
2a38: f7ea               imul     dx
2a3a: 8bd8               mov      bx, ax
2a3c: c7879e0e4000       mov      word ptr [bx + 0xe9e], 0x40
2a42: 8bc6               mov      ax, si
2a44: ba2800             mov      dx, 0x28
2a47: f7ea               imul     dx
2a49: 8bd8               mov      bx, ax
2a4b: c787a00e1400       mov      word ptr [bx + 0xea0], 0x14
2a51: 8bc6               mov      ax, si
2a53: ba2800             mov      dx, 0x28
2a56: f7ea               imul     dx
2a58: 8bd8               mov      bx, ax
2a5a: c787b60e1200       mov      word ptr [bx + 0xeb6], 0x12
2a60: 8bc6               mov      ax, si
2a62: ba2800             mov      dx, 0x28
2a65: f7ea               imul     dx
2a67: 8b16fe12           mov      dx, word ptr [0x12fe]
2a6b: 8bd8               mov      bx, ax
2a6d: 8997bc0e           mov      word ptr [bx + 0xebc], dx
2a71: 8bc6               mov      ax, si
2a73: ba2800             mov      dx, 0x28
2a76: f7ea               imul     dx
2a78: 8b160013           mov      dx, word ptr [0x1300]
2a7c: 8bd8               mov      bx, ax
2a7e: 8997be0e           mov      word ptr [bx + 0xebe], dx
2a82: 5f                 pop      di
2a83: 5e                 pop      si
2a84: 5d                 pop      bp
2a85: c3                 ret

explosion_score_reload
2a86: 55                 push     bp
2a87: 8bec               mov      bp, sp
2a89: 83ec02             sub      sp, 2
2a8c: 56                 push     si
2a8d: 57                 push     di
2a8e: 8b7604             mov      si, word ptr [bp + 4]
2a91: 8bc6               mov      ax, si
2a93: ba2800             mov      dx, 0x28
2a96: f7ea               imul     dx
2a98: 8bd8               mov      bx, ax
2a9a: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
2a9e: 50                 push     ax
2a9f: 8bc6               mov      ax, si
2aa1: ba2800             mov      dx, 0x28
2aa4: f7ea               imul     dx
2aa6: 8bd8               mov      bx, ax
2aa8: 58                 pop      ax
2aa9: 01879a0e           add      word ptr [bx + 0xe9a], ax
2aad: 8bc6               mov      ax, si
2aaf: ba2800             mov      dx, 0x28
2ab2: f7ea               imul     dx
2ab4: 8bd8               mov      bx, ax
2ab6: 83bfb60e1a         cmp      word ptr [bx + 0xeb6], 0x1a
2abb: 7d4f               jge      0x2b0c
2abd: 8bc6               mov      ax, si
2abf: ba2800             mov      dx, 0x28
2ac2: f7ea               imul     dx
2ac4: 8bd8               mov      bx, ax
2ac6: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
2aca: ff87b60e           inc      word ptr [bx + 0xeb6]
2ace: d1e7               shl      di, 1
2ad0: 8b85da12           mov      ax, word ptr [di + 0x12da]
2ad4: 50                 push     ax
2ad5: 8bc6               mov      ax, si
2ad7: ba2800             mov      dx, 0x28
2ada: f7ea               imul     dx
2adc: 8bd8               mov      bx, ax
2ade: 58                 pop      ax
2adf: 8987bc0e           mov      word ptr [bx + 0xebc], ax
2ae3: 8bc6               mov      ax, si
2ae5: ba2800             mov      dx, 0x28
2ae8: f7ea               imul     dx
2aea: 8bd8               mov      bx, ax
2aec: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
2af0: ff87b60e           inc      word ptr [bx + 0xeb6]
2af4: d1e7               shl      di, 1
2af6: 8b85da12           mov      ax, word ptr [di + 0x12da]
2afa: 50                 push     ax
2afb: 8bc6               mov      ax, si
2afd: ba2800             mov      dx, 0x28
2b00: f7ea               imul     dx
2b02: 8bd8               mov      bx, ax
2b04: 58                 pop      ax
2b05: 8987be0e           mov      word ptr [bx + 0xebe], ax
2b09: e9e501             jmp      0x2cf1
2b0c: 8bc6               mov      ax, si
2b0e: ba2800             mov      dx, 0x28
2b11: f7ea               imul     dx
2b13: 8bd8               mov      bx, ax
2b15: 83bfba0e02         cmp      word ptr [bx + 0xeba], 2
2b1a: 7403               je       0x2b1f
2b1c: e92801             jmp      0x2c47
2b1f: 8bc6               mov      ax, si
2b21: ba2800             mov      dx, 0x28
2b24: f7ea               imul     dx
2b26: 8bd8               mov      bx, ax
2b28: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
2b2c: 058dff             add      ax, 0xff8d
2b2f: 8946fe             mov      word ptr [bp - 2], ax
2b32: 9b                 wait
2b33: df46fe             fild     word ptr [bp - 2]
2b36: a1920e             mov      ax, word ptr [0xe92]
2b39: 0579ff             add      ax, 0xff79
2b3c: 8946fe             mov      word ptr [bp - 2], ax
2b3f: 9b                 wait
2b40: df46fe             fild     word ptr [bp - 2]
2b43: 9b                 wait
2b44: def9               fdivp    st(1)
2b46: 9b                 wait
2b47: d80e6e08           fmul     dword ptr [0x86e]
2b4b: 9b                 wait
2b4c: d9e8               fld1
2b4e: 9b                 wait
2b4f: dec1               faddp    st(1)
2b51: e8b720             call     0x4c0b
2b54: 50                 push     ax
2b55: 8bc6               mov      ax, si
2b57: ba2800             mov      dx, 0x28
2b5a: f7ea               imul     dx
2b5c: 8bd8               mov      bx, ax
2b5e: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
2b62: 99                 cdq
2b63: 33c2               xor      ax, dx
2b65: 2bc2               sub      ax, dx
2b67: 8bd0               mov      dx, ax
2b69: 58                 pop      ax
2b6a: f7ea               imul     dx
2b6c: ba6400             mov      dx, 0x64
2b6f: f7ea               imul     dx
2b71: 99                 cdq
2b72: 01067c13           add      word ptr [0x137c], ax
2b76: 11167e13           adc      word ptr [0x137e], dx
2b7a: a17e13             mov      ax, word ptr [0x137e]
2b7d: 8b167c13           mov      dx, word ptr [0x137c]
2b81: 2b16800e           sub      dx, word ptr [0xe80]
2b85: 1b06820e           sbb      ax, word ptr [0xe82]
2b89: 0bc0               or       ax, ax
2b8b: 7c2f               jl       0x2bbc
2b8d: 7504               jne      0x2b93
2b8f: 0bd2               or       dx, dx
2b91: 7229               jb       0x2bbc
2b93: 8106800ea861       add      word ptr [0xe80], 0x61a8
2b99: 8316820e00         adc      word ptr [0xe82], 0
2b9e: 833e900e09         cmp      word ptr [0xe90], 9
2ba3: 7d04               jge      0x2ba9
2ba5: ff06900e           inc      word ptr [0xe90]
2ba9: 6a02               push     2
2bab: e84701             call     0x2cf5
2bae: 83c402             add      sp, 2
2bb1: 6a01               push     1
2bb3: 68a900             push     0xa9
2bb6: e82216             call     0x41db
2bb9: 83c404             add      sp, 4
2bbc: 8bc6               mov      ax, si
2bbe: ba2800             mov      dx, 0x28
2bc1: f7ea               imul     dx
2bc3: 8bd8               mov      bx, ax
2bc5: c787980e0200       mov      word ptr [bx + 0xe98], 2
2bcb: 8bc6               mov      ax, si
2bcd: ba2800             mov      dx, 0x28
2bd0: f7ea               imul     dx
2bd2: 8bd8               mov      bx, ax
2bd4: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
2bda: 8bc6               mov      ax, si
2bdc: ba2800             mov      dx, 0x28
2bdf: f7ea               imul     dx
2be1: 8b160a13           mov      dx, word ptr [0x130a]
2be5: 8bd8               mov      bx, ax
2be7: 8997bc0e           mov      word ptr [bx + 0xebc], dx
2beb: 8bc6               mov      ax, si
2bed: ba2800             mov      dx, 0x28
2bf0: f7ea               imul     dx
2bf2: 8b160c13           mov      dx, word ptr [0x130c]
2bf6: 8bd8               mov      bx, ax
2bf8: 8997be0e           mov      word ptr [bx + 0xebe], dx
2bfc: 8bc6               mov      ax, si
2bfe: ba2800             mov      dx, 0x28
2c01: f7ea               imul     dx
2c03: 8bd8               mov      bx, ax
2c05: c7879a0e6b01       mov      word ptr [bx + 0xe9a], 0x16b
2c0b: 8bc6               mov      ax, si
2c0d: ba2800             mov      dx, 0x28
2c10: f7ea               imul     dx
2c12: 8bd8               mov      bx, ax
2c14: c7879c0e0c00       mov      word ptr [bx + 0xe9c], 0xc
2c1a: 8bc6               mov      ax, si
2c1c: ba2800             mov      dx, 0x28
2c1f: f7ea               imul     dx
2c21: 8bd8               mov      bx, ax
2c23: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
2c29: a18e0e             mov      ax, word ptr [0xe8e]
2c2c: ff0e8e0e           dec      word ptr [0xe8e]
2c30: 3d0800             cmp      ax, 8
2c33: 7e07               jle      0x2c3c
2c35: 56                 push     si
2c36: e8f407             call     0x342d
2c39: 83c402             add      sp, 2
2c3c: 6a02               push     2
2c3e: e8b400             call     0x2cf5
2c41: 83c402             add      sp, 2
2c44: e9aa00             jmp      0x2cf1
2c47: 8bc6               mov      ax, si
2c49: ba2800             mov      dx, 0x28
2c4c: f7ea               imul     dx
2c4e: 8bd8               mov      bx, ax
2c50: 83bfba0e03         cmp      word ptr [bx + 0xeba], 3
2c55: 7403               je       0x2c5a
2c57: e99700             jmp      0x2cf1
2c5a: 8bc6               mov      ax, si
2c5c: ba2800             mov      dx, 0x28
2c5f: f7ea               imul     dx
2c61: 8bd8               mov      bx, ax
2c63: c787980e0300       mov      word ptr [bx + 0xe98], 3
2c69: 8bc6               mov      ax, si
2c6b: ba2800             mov      dx, 0x28
2c6e: f7ea               imul     dx
2c70: 8bd8               mov      bx, ax
2c72: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
2c78: 8bc6               mov      ax, si
2c7a: ba2800             mov      dx, 0x28
2c7d: f7ea               imul     dx
2c7f: 8b160a13           mov      dx, word ptr [0x130a]
2c83: 8bd8               mov      bx, ax
2c85: 8997bc0e           mov      word ptr [bx + 0xebc], dx
2c89: 8bc6               mov      ax, si
2c8b: ba2800             mov      dx, 0x28
2c8e: f7ea               imul     dx
2c90: 8b160c13           mov      dx, word ptr [0x130c]
2c94: 8bd8               mov      bx, ax
2c96: 8997be0e           mov      word ptr [bx + 0xebe], dx
2c9a: 8bc6               mov      ax, si
2c9c: ba2800             mov      dx, 0x28
2c9f: f7ea               imul     dx
2ca1: 8bd8               mov      bx, ax
2ca3: c7879a0edf01       mov      word ptr [bx + 0xe9a], 0x1df
2ca9: 8bc6               mov      ax, si
2cab: ba2800             mov      dx, 0x28
2cae: f7ea               imul     dx
2cb0: 8bd8               mov      bx, ax
2cb2: c7879c0e1300       mov      word ptr [bx + 0xe9c], 0x13
2cb8: 8bc6               mov      ax, si
2cba: ba2800             mov      dx, 0x28
2cbd: f7ea               imul     dx
2cbf: 8bd8               mov      bx, ax
2cc1: c7879e0e0500       mov      word ptr [bx + 0xe9e], 5
2cc7: 8bc6               mov      ax, si
2cc9: ba2800             mov      dx, 0x28
2ccc: f7ea               imul     dx
2cce: 8bd8               mov      bx, ax
2cd0: c787a00e0b00       mov      word ptr [bx + 0xea0], 0xb
2cd6: 8bc6               mov      ax, si
2cd8: ba2800             mov      dx, 0x28
2cdb: f7ea               imul     dx
2cdd: 8bd8               mov      bx, ax
2cdf: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
2ce5: ff068c0e           inc      word ptr [0xe8c]
2ce9: 6a02               push     2
2ceb: e80700             call     0x2cf5
2cee: 83c402             add      sp, 2
2cf1: 5f                 pop      di
2cf2: 5e                 pop      si
2cf3: c9                 leave
2cf4: c3                 ret

level_setup
303f: e84aee             call     0x1e8c
3042: a15a13             mov      ax, word ptr [0x135a]
3045: ba0a00             mov      dx, 0xa
3048: f7ea               imul     dx
304a: ba5a02             mov      dx, 0x25a
304d: 83c204             add      dx, 4
3050: 03c2               add      ax, dx
3052: 8bd8               mov      bx, ax
3054: 8b07               mov      ax, word ptr [bx]
3056: a38e0e             mov      word ptr [0xe8e], ax
3059: a15a13             mov      ax, word ptr [0x135a]
305c: ba0a00             mov      dx, 0xa
305f: f7ea               imul     dx
3061: ba5a02             mov      dx, 0x25a
3064: 83c202             add      dx, 2
3067: 03c2               add      ax, dx
3069: 8bd8               mov      bx, ax
306b: 8b07               mov      ax, word ptr [bx]
306d: a38c0e             mov      word ptr [0xe8c], ax
3070: a15a13             mov      ax, word ptr [0x135a]
3073: ba0a00             mov      dx, 0xa
3076: f7ea               imul     dx
3078: 8bd8               mov      bx, ax
307a: 8b875a02           mov      ax, word ptr [bx + 0x25a]
307e: a35c02             mov      word ptr [0x25c], ax
3081: a15a13             mov      ax, word ptr [0x135a]
3084: ba0a00             mov      dx, 0xa
3087: f7ea               imul     dx
3089: ba5a02             mov      dx, 0x25a
308c: 83c206             add      dx, 6
308f: 03c2               add      ax, dx
3091: 8bd8               mov      bx, ax
3093: 8b07               mov      ax, word ptr [bx]
3095: a38a0e             mov      word ptr [0xe8a], ax
3098: a15a13             mov      ax, word ptr [0x135a]
309b: ba0a00             mov      dx, 0xa
309e: f7ea               imul     dx
30a0: ba5a02             mov      dx, 0x25a
30a3: 83c208             add      dx, 8
30a6: 03c2               add      ax, dx
30a8: 8bd8               mov      bx, ax
30aa: 8b07               mov      ax, word ptr [bx]
30ac: a3880e             mov      word ptr [0xe88], ax
30af: 6a01               push     1
30b1: e841fc             call     0x2cf5
30b4: 83c402             add      sp, 2
30b7: e8d802             call     0x3392
30ba: c70660020100       mov      word ptr [0x260], 1
30c0: c7067c0e0000       mov      word ptr [0xe7c], 0
30c6: c706860e0700       mov      word ptr [0xe86], 7
30cc: c706840e0000       mov      word ptr [0xe84], 0
30d2: c3                 ret

mine_update_reload
3118: 55                 push     bp
3119: 8bec               mov      bp, sp
311b: 56                 push     si
311c: 8b7604             mov      si, word ptr [bp + 4]
311f: 8bc6               mov      ax, si
3121: ba2800             mov      dx, 0x28
3124: f7ea               imul     dx
3126: 8bd8               mov      bx, ax
3128: 8b87ac0e           mov      ax, word ptr [bx + 0xeac]
312c: 50                 push     ax
312d: 8bc6               mov      ax, si
312f: ba2800             mov      dx, 0x28
3132: f7ea               imul     dx
3134: 8bd8               mov      bx, ax
3136: 58                 pop      ax
3137: 01879c0e           add      word ptr [bx + 0xe9c], ax
313b: 8bc6               mov      ax, si
313d: ba2800             mov      dx, 0x28
3140: f7ea               imul     dx
3142: 8bd8               mov      bx, ax
3144: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
3148: 50                 push     ax
3149: 8bc6               mov      ax, si
314b: ba2800             mov      dx, 0x28
314e: f7ea               imul     dx
3150: 8bd8               mov      bx, ax
3152: 58                 pop      ax
3153: 3b87b00e           cmp      ax, word ptr [bx + 0xeb0]
3157: 7e03               jle      0x315c
3159: e94801             jmp      0x32a4
315c: 8bc6               mov      ax, si
315e: ba2800             mov      dx, 0x28
3161: f7ea               imul     dx
3163: 8bd8               mov      bx, ax
3165: 83bf9c0e13         cmp      word ptr [bx + 0xe9c], 0x13
316a: 7f03               jg       0x316f
316c: e93501             jmp      0x32a4
316f: 8bc6               mov      ax, si
3171: ba2800             mov      dx, 0x28
3174: f7ea               imul     dx
3176: 8bd8               mov      bx, ax
3178: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
317c: 050300             add      ax, 3
317f: 3b069a0e           cmp      ax, word ptr [0xe9a]
3183: 7f03               jg       0x3188
3185: e9dc00             jmp      0x3264
3188: 8bc6               mov      ax, si
318a: ba2800             mov      dx, 0x28
318d: f7ea               imul     dx
318f: 8b169a0e           mov      dx, word ptr [0xe9a]
3193: 83c268             add      dx, 0x68
3196: 8bd8               mov      bx, ax
3198: 39979a0e           cmp      word ptr [bx + 0xe9a], dx
319c: 7c03               jl       0x31a1
319e: e9c300             jmp      0x3264
31a1: 6a01               push     1
31a3: 68a400             push     0xa4
31a6: e83210             call     0x41db
31a9: 83c404             add      sp, 4
31ac: 8bc6               mov      ax, si
31ae: ba2800             mov      dx, 0x28
31b1: f7ea               imul     dx
31b3: 8bd8               mov      bx, ax
31b5: 8b87980e           mov      ax, word ptr [bx + 0xe98]
31b9: 50                 push     ax
31ba: 8bc6               mov      ax, si
31bc: ba2800             mov      dx, 0x28
31bf: f7ea               imul     dx
31c1: 8bd8               mov      bx, ax
31c3: 58                 pop      ax
31c4: 8987ba0e           mov      word ptr [bx + 0xeba], ax
31c8: 8bc6               mov      ax, si
31ca: ba2800             mov      dx, 0x28
31cd: f7ea               imul     dx
31cf: 8bd8               mov      bx, ax
31d1: c787980e0600       mov      word ptr [bx + 0xe98], 6
31d7: 8bc6               mov      ax, si
31d9: ba2800             mov      dx, 0x28
31dc: f7ea               imul     dx
31de: 8bd8               mov      bx, ax
31e0: 83af9a0e22         sub      word ptr [bx + 0xe9a], 0x22
31e5: 8bc6               mov      ax, si
31e7: ba2800             mov      dx, 0x28
31ea: f7ea               imul     dx
31ec: 8bd8               mov      bx, ax
31ee: 83af9c0e05         sub      word ptr [bx + 0xe9c], 5
31f3: 8bc6               mov      ax, si
31f5: ba2800             mov      dx, 0x28
31f8: f7ea               imul     dx
31fa: 8bd8               mov      bx, ax
31fc: c7879e0e4000       mov      word ptr [bx + 0xe9e], 0x40
3202: 8bc6               mov      ax, si
3204: ba2800             mov      dx, 0x28
3207: f7ea               imul     dx
3209: 8bd8               mov      bx, ax
320b: c787a00e1400       mov      word ptr [bx + 0xea0], 0x14
3211: 8bc6               mov      ax, si
3213: ba2800             mov      dx, 0x28
3216: f7ea               imul     dx
3218: 8bd8               mov      bx, ax
321a: c787b60e1200       mov      word ptr [bx + 0xeb6], 0x12
3220: 8bc6               mov      ax, si
3222: ba2800             mov      dx, 0x28
3225: f7ea               imul     dx
3227: 8b16fe12           mov      dx, word ptr [0x12fe]
322b: 8bd8               mov      bx, ax
322d: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3231: 8bc6               mov      ax, si
3233: ba2800             mov      dx, 0x28
3236: f7ea               imul     dx
3238: 8b160013           mov      dx, word ptr [0x1300]
323c: 8bd8               mov      bx, ax
323e: 8997be0e           mov      word ptr [bx + 0xebe], dx
3242: c706980e0700       mov      word ptr [0xe98], 7
3248: c706b60e1c00       mov      word ptr [0xeb6], 0x1c
324e: a11213             mov      ax, word ptr [0x1312]
3251: a3bc0e             mov      word ptr [0xebc], ax
3254: a11413             mov      ax, word ptr [0x1314]
3257: a3be0e             mov      word ptr [0xebe], ax
325a: 6a02               push     2
325c: e896fa             call     0x2cf5
325f: 83c402             add      sp, 2
3262: eb40               jmp      0x32a4
3264: 8bc6               mov      ax, si
3266: ba2800             mov      dx, 0x28
3269: f7ea               imul     dx
326b: 8bd8               mov      bx, ax
326d: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
3273: 8bc6               mov      ax, si
3275: ba2800             mov      dx, 0x28
3278: f7ea               imul     dx
327a: 8b160a13           mov      dx, word ptr [0x130a]
327e: 8bd8               mov      bx, ax
3280: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3284: 8bc6               mov      ax, si
3286: ba2800             mov      dx, 0x28
3289: f7ea               imul     dx
328b: 8b160c13           mov      dx, word ptr [0x130c]
328f: 8bd8               mov      bx, ax
3291: 8997be0e           mov      word ptr [bx + 0xebe], dx
3295: 8bc6               mov      ax, si
3297: ba2800             mov      dx, 0x28
329a: f7ea               imul     dx
329c: 8bd8               mov      bx, ax
329e: c787980e0600       mov      word ptr [bx + 0xe98], 6
32a4: 5e                 pop      si
32a5: 5d                 pop      bp
32a6: c3                 ret
32a7: 55                 push     bp
32a8: 8bec               mov      bp, sp
32aa: 56                 push     si
32ab: 57                 push     di
32ac: 8b7604             mov      si, word ptr [bp + 4]
32af: 8bc6               mov      ax, si
32b1: ba2800             mov      dx, 0x28
32b4: f7ea               imul     dx
32b6: 8bd8               mov      bx, ax
32b8: 83bfb60e1a         cmp      word ptr [bx + 0xeb6], 0x1a
32bd: 7d4f               jge      0x330e
32bf: 8bc6               mov      ax, si
32c1: ba2800             mov      dx, 0x28
32c4: f7ea               imul     dx
32c6: 8bd8               mov      bx, ax
32c8: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
32cc: ff87b60e           inc      word ptr [bx + 0xeb6]
32d0: d1e7               shl      di, 1
32d2: 8b85da12           mov      ax, word ptr [di + 0x12da]
32d6: 50                 push     ax
32d7: 8bc6               mov      ax, si
32d9: ba2800             mov      dx, 0x28
32dc: f7ea               imul     dx
32de: 8bd8               mov      bx, ax
32e0: 58                 pop      ax
32e1: 8987bc0e           mov      word ptr [bx + 0xebc], ax
32e5: 8bc6               mov      ax, si
32e7: ba2800             mov      dx, 0x28
32ea: f7ea               imul     dx
32ec: 8bd8               mov      bx, ax
32ee: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
32f2: ff87b60e           inc      word ptr [bx + 0xeb6]
32f6: d1e7               shl      di, 1
32f8: 8b85da12           mov      ax, word ptr [di + 0x12da]
32fc: 50                 push     ax
32fd: 8bc6               mov      ax, si
32ff: ba2800             mov      dx, 0x28
3302: f7ea               imul     dx
3304: 8bd8               mov      bx, ax
3306: 58                 pop      ax
3307: 8987be0e           mov      word ptr [bx + 0xebe], ax
330b: e98000             jmp      0x338e
330e: 8bc6               mov      ax, si
3310: ba2800             mov      dx, 0x28
3313: f7ea               imul     dx
3315: 8bd8               mov      bx, ax
3317: c787980e0400       mov      word ptr [bx + 0xe98], 4
331d: 8bc6               mov      ax, si
331f: ba2800             mov      dx, 0x28
3322: f7ea               imul     dx
3324: 8bd8               mov      bx, ax
3326: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
332c: 8bc6               mov      ax, si
332e: ba2800             mov      dx, 0x28
3331: f7ea               imul     dx
3333: 8b160a13           mov      dx, word ptr [0x130a]
3337: 8bd8               mov      bx, ax
3339: 8997bc0e           mov      word ptr [bx + 0xebc], dx
333d: 8bc6               mov      ax, si
333f: ba2800             mov      dx, 0x28
3342: f7ea               imul     dx
3344: 8b160c13           mov      dx, word ptr [0x130c]
3348: 8bd8               mov      bx, ax
334a: 8997be0e           mov      word ptr [bx + 0xebe], dx
334e: 8bc6               mov      ax, si
3350: ba2800             mov      dx, 0x28
3353: f7ea               imul     dx
3355: 8bd8               mov      bx, ax
3357: c7879a0edf01       mov      word ptr [bx + 0xe9a], 0x1df
335d: 8bc6               mov      ax, si
335f: ba2800             mov      dx, 0x28
3362: f7ea               imul     dx
3364: 8bd8               mov      bx, ax
3366: c7879c0e1300       mov      word ptr [bx + 0xe9c], 0x13
336c: 8bc6               mov      ax, si
336e: ba2800             mov      dx, 0x28
3371: f7ea               imul     dx
3373: 8bd8               mov      bx, ax
3375: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
337b: ff065c02           inc      word ptr [0x25c]
337f: 833e900e00         cmp      word ptr [0xe90], 0
3384: 7508               jne      0x338e
3386: c70660020000       mov      word ptr [0x260], 0
338c: eb00               jmp      0x338e
338e: 5f                 pop      di
338f: 5e                 pop      si
3390: 5d                 pop      bp
3391: c3                 ret

submarine_spawn
342d: 55                 push     bp
342e: 8bec               mov      bp, sp
3430: 56                 push     si
3431: 8b7604             mov      si, word ptr [bp + 4]
3434: 8bc6               mov      ax, si
3436: ba2800             mov      dx, 0x28
3439: f7ea               imul     dx
343b: 8bd8               mov      bx, ax
343d: c787980e0200       mov      word ptr [bx + 0xe98], 2
3443: 8bc6               mov      ax, si
3445: ba2800             mov      dx, 0x28
3448: f7ea               imul     dx
344a: 8bd8               mov      bx, ax
344c: c7879e0e4000       mov      word ptr [bx + 0xe9e], 0x40
3452: 8bc6               mov      ax, si
3454: ba2800             mov      dx, 0x28
3457: f7ea               imul     dx
3459: 8bd8               mov      bx, ax
345b: c787a00e1400       mov      word ptr [bx + 0xea0], 0x14
3461: a15a13             mov      ax, word ptr [0x135a]
3464: ba0a00             mov      dx, 0xa
3467: f7ea               imul     dx
3469: ba5a02             mov      dx, 0x25a
346c: 83c204             add      dx, 4
346f: 03c2               add      ax, dx
3471: 8bd8               mov      bx, ax
3473: 3937               cmp      word ptr [bx], si
3475: 7d03               jge      0x347a
3477: e9fa00             jmp      0x3574
347a: 8bc6               mov      ax, si
347c: ba2800             mov      dx, 0x28
347f: f7ea               imul     dx
3481: 8bd8               mov      bx, ax
3483: c787b60e0200       mov      word ptr [bx + 0xeb6], 2
3489: 8bc6               mov      ax, si
348b: ba2800             mov      dx, 0x28
348e: f7ea               imul     dx
3490: 8b16de12           mov      dx, word ptr [0x12de]
3494: 8bd8               mov      bx, ax
3496: 8997bc0e           mov      word ptr [bx + 0xebc], dx
349a: 8bc6               mov      ax, si
349c: ba2800             mov      dx, 0x28
349f: f7ea               imul     dx
34a1: 8b16e012           mov      dx, word ptr [0x12e0]
34a5: 8bd8               mov      bx, ax
34a7: 8997be0e           mov      word ptr [bx + 0xebe], dx
34ab: 6a00               push     0
34ad: 680080             push     0x8000
34b0: e86c1a             call     0x4f1f
34b3: 99                 cdq
34b4: d1e0               shl      ax, 1
34b6: d1d2               rcl      dx, 1
34b8: 52                 push     dx
34b9: 50                 push     ax
34ba: e84f18             call     0x4d0c
34bd: 0bc0               or       ax, ax
34bf: 742d               je       0x34ee
34c1: 6a00               push     0
34c3: 680080             push     0x8000
34c6: e8561a             call     0x4f1f
34c9: 99                 cdq
34ca: 50                 push     ax
34cb: 52                 push     dx
34cc: 33d2               xor      dx, dx
34ce: b8c800             mov      ax, 0xc8
34d1: 59                 pop      cx
34d2: 5b                 pop      bx
34d3: e8051a             call     0x4edb
34d6: 52                 push     dx
34d7: 50                 push     ax
34d8: e83118             call     0x4d0c
34db: f7d8               neg      ax
34dd: 50                 push     ax
34de: 8bc6               mov      ax, si
34e0: ba2800             mov      dx, 0x28
34e3: f7ea               imul     dx
34e5: 8bd8               mov      bx, ax
34e7: 58                 pop      ax
34e8: 89879a0e           mov      word ptr [bx + 0xe9a], ax
34ec: eb2c               jmp      0x351a
34ee: 6a00               push     0
34f0: 680080             push     0x8000
34f3: e8291a             call     0x4f1f
34f6: 99                 cdq
34f7: 50                 push     ax
34f8: 52                 push     dx
34f9: 33d2               xor      dx, dx
34fb: b8c800             mov      ax, 0xc8
34fe: 59                 pop      cx
34ff: 5b                 pop      bx
3500: e8d819             call     0x4edb
3503: 52                 push     dx
3504: 50                 push     ax
3505: e80418             call     0x4d0c
3508: 058002             add      ax, 0x280
350b: 50                 push     ax
350c: 8bc6               mov      ax, si
350e: ba2800             mov      dx, 0x28
3511: f7ea               imul     dx
3513: 8bd8               mov      bx, ax
3515: 58                 pop      ax
3516: 89879a0e           mov      word ptr [bx + 0xe9a], ax
351a: 6a00               push     0
351c: 680080             push     0x8000
351f: e8fd19             call     0x4f1f
3522: 99                 cdq
3523: 50                 push     ax
3524: a1920e             mov      ax, word ptr [0xe92]
3527: 0579ff             add      ax, 0xff79
352a: 52                 push     dx
352b: 99                 cdq
352c: 59                 pop      cx
352d: 5b                 pop      bx
352e: e8aa19             call     0x4edb
3531: 52                 push     dx
3532: 50                 push     ax
3533: e8d617             call     0x4d0c
3536: 057300             add      ax, 0x73
3539: 50                 push     ax
353a: 8bc6               mov      ax, si
353c: ba2800             mov      dx, 0x28
353f: f7ea               imul     dx
3541: 8bd8               mov      bx, ax
3543: 58                 pop      ax
3544: 89879c0e           mov      word ptr [bx + 0xe9c], ax
3548: 6a00               push     0
354a: 680080             push     0x8000
354d: e8cf19             call     0x4f1f
3550: 99                 cdq
3551: 50                 push     ax
3552: 52                 push     dx
3553: 33d2               xor      dx, dx
3555: b80300             mov      ax, 3
3558: 59                 pop      cx
3559: 5b                 pop      bx
355a: e87e19             call     0x4edb
355d: 52                 push     dx
355e: 50                 push     ax
355f: e8aa17             call     0x4d0c
3562: 40                 inc      ax
3563: 50                 push     ax
3564: 8bc6               mov      ax, si
3566: ba2800             mov      dx, 0x28
3569: f7ea               imul     dx
356b: 8bd8               mov      bx, ax
356d: 58                 pop      ax
356e: 8987aa0e           mov      word ptr [bx + 0xeaa], ax
3572: eb5e               jmp      0x35d2
3574: 8bc6               mov      ax, si
3576: ba2800             mov      dx, 0x28
3579: f7ea               imul     dx
357b: 8bd8               mov      bx, ax
357d: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
3583: 8bc6               mov      ax, si
3585: ba2800             mov      dx, 0x28
3588: f7ea               imul     dx
358a: 8b160a13           mov      dx, word ptr [0x130a]
358e: 8bd8               mov      bx, ax
3590: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3594: 8bc6               mov      ax, si
3596: ba2800             mov      dx, 0x28
3599: f7ea               imul     dx
359b: 8b160c13           mov      dx, word ptr [0x130c]
359f: 8bd8               mov      bx, ax
35a1: 8997be0e           mov      word ptr [bx + 0xebe], dx
35a5: 8bc6               mov      ax, si
35a7: ba2800             mov      dx, 0x28
35aa: f7ea               imul     dx
35ac: 8bd8               mov      bx, ax
35ae: c7879a0e6b01       mov      word ptr [bx + 0xe9a], 0x16b
35b4: 8bc6               mov      ax, si
35b6: ba2800             mov      dx, 0x28
35b9: f7ea               imul     dx
35bb: 8bd8               mov      bx, ax
35bd: c7879c0e0c00       mov      word ptr [bx + 0xe9c], 0xc
35c3: 8bc6               mov      ax, si
35c5: ba2800             mov      dx, 0x28
35c8: f7ea               imul     dx
35ca: 8bd8               mov      bx, ax
35cc: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
35d2: 8bc6               mov      ax, si
35d4: ba2800             mov      dx, 0x28
35d7: f7ea               imul     dx
35d9: 8bd8               mov      bx, ax
35db: c787a20e0000       mov      word ptr [bx + 0xea2], 0
35e1: 8bc6               mov      ax, si
35e3: ba2800             mov      dx, 0x28
35e6: f7ea               imul     dx
35e8: 8bd8               mov      bx, ax
35ea: c787a40e0000       mov      word ptr [bx + 0xea4], 0
35f0: 8bc6               mov      ax, si
35f2: ba2800             mov      dx, 0x28
35f5: f7ea               imul     dx
35f7: 8bd8               mov      bx, ax
35f9: c787a60e0000       mov      word ptr [bx + 0xea6], 0
35ff: 8bc6               mov      ax, si
3601: ba2800             mov      dx, 0x28
3604: f7ea               imul     dx
3606: 8bd8               mov      bx, ax
3608: c787a80e1e00       mov      word ptr [bx + 0xea8], 0x1e
360e: 8bc6               mov      ax, si
3610: ba2800             mov      dx, 0x28
3613: f7ea               imul     dx
3615: 8bd8               mov      bx, ax
3617: c787ac0e0000       mov      word ptr [bx + 0xeac], 0
361d: 8bc6               mov      ax, si
361f: ba2800             mov      dx, 0x28
3622: f7ea               imul     dx
3624: 8bd8               mov      bx, ax
3626: c787ae0e0000       mov      word ptr [bx + 0xeae], 0
362c: 8bc6               mov      ax, si
362e: ba2800             mov      dx, 0x28
3631: f7ea               imul     dx
3633: 8bd8               mov      bx, ax
3635: c787b00e3700       mov      word ptr [bx + 0xeb0], 0x37
363b: 8bc6               mov      ax, si
363d: ba2800             mov      dx, 0x28
3640: f7ea               imul     dx
3642: 8bd8               mov      bx, ax
3644: c787b20e4002       mov      word ptr [bx + 0xeb2], 0x240
364a: 8bc6               mov      ax, si
364c: ba2800             mov      dx, 0x28
364f: f7ea               imul     dx
3651: 8b16920e           mov      dx, word ptr [0xe92]
3655: 83c2ec             add      dx, -0x14
3658: 8bd8               mov      bx, ax
365a: 8997b40e           mov      word ptr [bx + 0xeb4], dx
365e: 8bc6               mov      ax, si
3660: ba2800             mov      dx, 0x28
3663: f7ea               imul     dx
3665: 8bd8               mov      bx, ax
3667: c787b80e0200       mov      word ptr [bx + 0xeb8], 2
366d: 8bc6               mov      ax, si
366f: ba2800             mov      dx, 0x28
3672: f7ea               imul     dx
3674: 8bd8               mov      bx, ax
3676: c787ba0e0000       mov      word ptr [bx + 0xeba], 0
367c: 5e                 pop      si
367d: 5d                 pop      bp
367e: c3                 ret

boat_death
367f: 833eb60e24         cmp      word ptr [0xeb6], 0x24
3684: 7d24               jge      0x36aa
3686: 8b1eb60e           mov      bx, word ptr [0xeb6]
368a: d1e3               shl      bx, 1
368c: 8b87da12           mov      ax, word ptr [bx + 0x12da]
3690: a3bc0e             mov      word ptr [0xebc], ax
3693: ff06b60e           inc      word ptr [0xeb6]
3697: 8b1eb60e           mov      bx, word ptr [0xeb6]
369b: d1e3               shl      bx, 1
369d: 8b87da12           mov      ax, word ptr [bx + 0x12da]
36a1: a3be0e             mov      word ptr [0xebe], ax
36a4: ff06b60e           inc      word ptr [0xeb6]
36a8: eb38               jmp      0x36e2
36aa: c706980e0100       mov      word ptr [0xe98], 1
36b0: c706aa0e0000       mov      word ptr [0xeaa], 0
36b6: ff0e900e           dec      word ptr [0xe90]
36ba: 7414               je       0x36d0
36bc: ff36d012           push     word ptr [0x12d0]
36c0: 680004             push     0x400
36c3: 6a00               push     0
36c5: 6a00               push     0
36c7: 6a00               push     0
36c9: 9affff0000         lcall    0, 0xffff
36ce: eb12               jmp      0x36e2
36d0: ff36d012           push     word ptr [0x12d0]
36d4: 680204             push     0x402
36d7: 6a00               push     0
36d9: 6a00               push     0
36db: 6a00               push     0
36dd: 9affff0000         lcall    0, 0xffff
36e2: c3                 ret

plane_and_birds
3b56: 55                 push     bp
3b57: 8bec               mov      bp, sp
3b59: 83ec02             sub      sp, 2
3b5c: 56                 push     si
3b5d: 57                 push     di
3b5e: 6a00               push     0
3b60: 680080             push     0x8000
3b63: e8b913             call     0x4f1f
3b66: 99                 cdq
3b67: 50                 push     ax
3b68: 52                 push     dx
3b69: 33d2               xor      dx, dx
3b6b: b83d00             mov      ax, 0x3d
3b6e: 59                 pop      cx
3b6f: 5b                 pop      bx
3b70: e86813             call     0x4edb
3b73: 52                 push     dx
3b74: 50                 push     ax
3b75: e89411             call     0x4d0c
3b78: 8946fe             mov      word ptr [bp - 2], ax
3b7b: 33ff               xor      di, di
3b7d: e91701             jmp      0x3c97
3b80: be0100             mov      si, 1
3b83: e90801             jmp      0x3c8e
3b86: 8bc6               mov      ax, si
3b88: ba2800             mov      dx, 0x28
3b8b: f7ea               imul     dx
3b8d: 8bd8               mov      bx, ax
3b8f: 83bf9c0e0c         cmp      word ptr [bx + 0xe9c], 0xc
3b94: 7403               je       0x3b99
3b96: e9f400             jmp      0x3c8d
3b99: 8bc6               mov      ax, si
3b9b: ba2800             mov      dx, 0x28
3b9e: f7ea               imul     dx
3ba0: 8bd8               mov      bx, ax
3ba2: 83bf980e02         cmp      word ptr [bx + 0xe98], 2
3ba7: 7403               je       0x3bac
3ba9: e9e100             jmp      0x3c8d
3bac: 8bc6               mov      ax, si
3bae: ba2800             mov      dx, 0x28
3bb1: f7ea               imul     dx
3bb3: 8bd8               mov      bx, ax
3bb5: c787980e0800       mov      word ptr [bx + 0xe98], 8
3bbb: 8bc6               mov      ax, si
3bbd: ba2800             mov      dx, 0x28
3bc0: f7ea               imul     dx
3bc2: 8bd8               mov      bx, ax
3bc4: 89bfba0e           mov      word ptr [bx + 0xeba], di
3bc8: 8bc6               mov      ax, si
3bca: ba2800             mov      dx, 0x28
3bcd: f7ea               imul     dx
3bcf: 8bd8               mov      bx, ax
3bd1: c787ae0ec0ff       mov      word ptr [bx + 0xeae], 0xffc0
3bd7: 8bc6               mov      ax, si
3bd9: ba2800             mov      dx, 0x28
3bdc: f7ea               imul     dx
3bde: 8bd8               mov      bx, ax
3be0: c787aa0efeff       mov      word ptr [bx + 0xeaa], 0xfffe
3be6: 8bc6               mov      ax, si
3be8: ba2800             mov      dx, 0x28
3beb: f7ea               imul     dx
3bed: 8b56fe             mov      dx, word ptr [bp - 2]
3bf0: 8bd8               mov      bx, ax
3bf2: 89979c0e           mov      word ptr [bx + 0xe9c], dx
3bf6: 8bc6               mov      ax, si
3bf8: ba2800             mov      dx, 0x28
3bfb: f7ea               imul     dx
3bfd: 8bd8               mov      bx, ax
3bff: c787b60e2400       mov      word ptr [bx + 0xeb6], 0x24
3c05: 0bff               or       di, di
3c07: 7537               jne      0x3c40
3c09: 89367c0e           mov      word ptr [0xe7c], si
3c0d: 8bc6               mov      ax, si
3c0f: ba2800             mov      dx, 0x28
3c12: f7ea               imul     dx
3c14: 8bd8               mov      bx, ax
3c16: c7879a0e8002       mov      word ptr [bx + 0xe9a], 0x280
3c1c: 8bc6               mov      ax, si
3c1e: ba2800             mov      dx, 0x28
3c21: f7ea               imul     dx
3c23: 8b162213           mov      dx, word ptr [0x1322]
3c27: 8bd8               mov      bx, ax
3c29: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3c2d: 8bc6               mov      ax, si
3c2f: ba2800             mov      dx, 0x28
3c32: f7ea               imul     dx
3c34: 8b162413           mov      dx, word ptr [0x1324]
3c38: 8bd8               mov      bx, ax
3c3a: 8997be0e           mov      word ptr [bx + 0xebe], dx
3c3e: eb56               jmp      0x3c96
3c40: 8bc7               mov      ax, di
3c42: c1e006             shl      ax, 6
3c45: 058a02             add      ax, 0x28a
3c48: 50                 push     ax
3c49: 8bc6               mov      ax, si
3c4b: ba2800             mov      dx, 0x28
3c4e: f7ea               imul     dx
3c50: 8bd8               mov      bx, ax
3c52: 58                 pop      ax
3c53: 89879a0e           mov      word ptr [bx + 0xe9a], ax
3c57: 8bdf               mov      bx, di
3c59: d1e3               shl      bx, 1
3c5b: d1e3               shl      bx, 1
3c5d: 8b872a13           mov      ax, word ptr [bx + 0x132a]
3c61: 50                 push     ax
3c62: 8bc6               mov      ax, si
3c64: ba2800             mov      dx, 0x28
3c67: f7ea               imul     dx
3c69: 8bd8               mov      bx, ax
3c6b: 58                 pop      ax
3c6c: 8987bc0e           mov      word ptr [bx + 0xebc], ax
3c70: 8bdf               mov      bx, di
3c72: d1e3               shl      bx, 1
3c74: d1e3               shl      bx, 1
3c76: 8b872c13           mov      ax, word ptr [bx + 0x132c]
3c7a: 50                 push     ax
3c7b: 8bc6               mov      ax, si
3c7d: ba2800             mov      dx, 0x28
3c80: f7ea               imul     dx
3c82: 8bd8               mov      bx, ax
3c84: 58                 pop      ax
3c85: 8987be0e           mov      word ptr [bx + 0xebe], ax
3c89: eb0b               jmp      0x3c96
3c8b: eb09               jmp      0x3c96
3c8d: 46                 inc      si
3c8e: 83fe09             cmp      si, 9
3c91: 7d03               jge      0x3c96
3c93: e9f0fe             jmp      0x3b86
3c96: 47                 inc      di
3c97: 83ff03             cmp      di, 3
3c9a: 7d03               jge      0x3c9f
3c9c: e9e1fe             jmp      0x3b80
3c9f: 5f                 pop      di
3ca0: 5e                 pop      si
3ca1: c9                 leave
3ca2: c3                 ret
3ca3: 55                 push     bp
3ca4: 8bec               mov      bp, sp
3ca6: 56                 push     si
3ca7: 57                 push     di
3ca8: 8b7604             mov      si, word ptr [bp + 4]
3cab: 8bc6               mov      ax, si
3cad: ba2800             mov      dx, 0x28
3cb0: f7ea               imul     dx
3cb2: 8bd8               mov      bx, ax
3cb4: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
3cb8: 50                 push     ax
3cb9: 8bc6               mov      ax, si
3cbb: ba2800             mov      dx, 0x28
3cbe: f7ea               imul     dx
3cc0: 8bd8               mov      bx, ax
3cc2: 58                 pop      ax
3cc3: 01879a0e           add      word ptr [bx + 0xe9a], ax
3cc7: 8bc6               mov      ax, si
3cc9: ba2800             mov      dx, 0x28
3ccc: f7ea               imul     dx
3cce: 8bd8               mov      bx, ax
3cd0: 83bfba0e00         cmp      word ptr [bx + 0xeba], 0
3cd5: 7403               je       0x3cda
3cd7: e98f00             jmp      0x3d69
3cda: 8bc6               mov      ax, si
3cdc: ba2800             mov      dx, 0x28
3cdf: f7ea               imul     dx
3ce1: 8bd8               mov      bx, ax
3ce3: 83bfb60e29         cmp      word ptr [bx + 0xeb6], 0x29
3ce8: 7d4e               jge      0x3d38
3cea: 8bc6               mov      ax, si
3cec: ba2800             mov      dx, 0x28
3cef: f7ea               imul     dx
3cf1: 8bd8               mov      bx, ax
3cf3: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
3cf7: ff87b60e           inc      word ptr [bx + 0xeb6]
3cfb: d1e7               shl      di, 1
3cfd: 8b85da12           mov      ax, word ptr [di + 0x12da]
3d01: 50                 push     ax
3d02: 8bc6               mov      ax, si
3d04: ba2800             mov      dx, 0x28
3d07: f7ea               imul     dx
3d09: 8bd8               mov      bx, ax
3d0b: 58                 pop      ax
3d0c: 8987bc0e           mov      word ptr [bx + 0xebc], ax
3d10: 8bc6               mov      ax, si
3d12: ba2800             mov      dx, 0x28
3d15: f7ea               imul     dx
3d17: 8bd8               mov      bx, ax
3d19: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
3d1d: ff87b60e           inc      word ptr [bx + 0xeb6]
3d21: d1e7               shl      di, 1
3d23: 8b85da12           mov      ax, word ptr [di + 0x12da]
3d27: 50                 push     ax
3d28: 8bc6               mov      ax, si
3d2a: ba2800             mov      dx, 0x28
3d2d: f7ea               imul     dx
3d2f: 8bd8               mov      bx, ax
3d31: 58                 pop      ax
3d32: 8987be0e           mov      word ptr [bx + 0xebe], ax
3d36: eb31               jmp      0x3d69
3d38: 8bc6               mov      ax, si
3d3a: ba2800             mov      dx, 0x28
3d3d: f7ea               imul     dx
3d3f: 8bd8               mov      bx, ax
3d41: c787b60e2400       mov      word ptr [bx + 0xeb6], 0x24
3d47: 8bc6               mov      ax, si
3d49: ba2800             mov      dx, 0x28
3d4c: f7ea               imul     dx
3d4e: 8b162213           mov      dx, word ptr [0x1322]
3d52: 8bd8               mov      bx, ax
3d54: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3d58: 8bc6               mov      ax, si
3d5a: ba2800             mov      dx, 0x28
3d5d: f7ea               imul     dx
3d5f: 8b162413           mov      dx, word ptr [0x1324]
3d63: 8bd8               mov      bx, ax
3d65: 8997be0e           mov      word ptr [bx + 0xebe], dx
3d69: 8bc6               mov      ax, si
3d6b: ba2800             mov      dx, 0x28
3d6e: f7ea               imul     dx
3d70: 8bd8               mov      bx, ax
3d72: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
3d76: 50                 push     ax
3d77: 8bc6               mov      ax, si
3d79: ba2800             mov      dx, 0x28
3d7c: f7ea               imul     dx
3d7e: 8bd8               mov      bx, ax
3d80: 58                 pop      ax
3d81: 3b87ae0e           cmp      ax, word ptr [bx + 0xeae]
3d85: 7e03               jle      0x3d8a
3d87: e98b00             jmp      0x3e15
3d8a: 8bc6               mov      ax, si
3d8c: ba2800             mov      dx, 0x28
3d8f: f7ea               imul     dx
3d91: 8bd8               mov      bx, ax
3d93: c787980e0200       mov      word ptr [bx + 0xe98], 2
3d99: 8bc6               mov      ax, si
3d9b: ba2800             mov      dx, 0x28
3d9e: f7ea               imul     dx
3da0: 8bd8               mov      bx, ax
3da2: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
3da8: 8bc6               mov      ax, si
3daa: ba2800             mov      dx, 0x28
3dad: f7ea               imul     dx
3daf: 8b160a13           mov      dx, word ptr [0x130a]
3db3: 8bd8               mov      bx, ax
3db5: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3db9: 8bc6               mov      ax, si
3dbb: ba2800             mov      dx, 0x28
3dbe: f7ea               imul     dx
3dc0: 8b160c13           mov      dx, word ptr [0x130c]
3dc4: 8bd8               mov      bx, ax
3dc6: 8997be0e           mov      word ptr [bx + 0xebe], dx
3dca: 8bc6               mov      ax, si
3dcc: ba2800             mov      dx, 0x28
3dcf: f7ea               imul     dx
3dd1: 8bd8               mov      bx, ax
3dd3: c7879a0e6b01       mov      word ptr [bx + 0xe9a], 0x16b
3dd9: 8bc6               mov      ax, si
3ddb: ba2800             mov      dx, 0x28
3dde: f7ea               imul     dx
3de0: 8bd8               mov      bx, ax
3de2: c7879c0e0c00       mov      word ptr [bx + 0xe9c], 0xc
3de8: 8bc6               mov      ax, si
3dea: ba2800             mov      dx, 0x28
3ded: f7ea               imul     dx
3def: 8bd8               mov      bx, ax
3df1: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
3df7: 8bc6               mov      ax, si
3df9: ba2800             mov      dx, 0x28
3dfc: f7ea               imul     dx
3dfe: 8bd8               mov      bx, ax
3e00: 83bfba0e02         cmp      word ptr [bx + 0xeba], 2
3e05: 750e               jne      0x3e15
3e07: c7067c0e0000       mov      word ptr [0xe7c], 0
3e0d: c706860e0700       mov      word ptr [0xe86], 7
3e13: eb00               jmp      0x3e15
3e15: 5f                 pop      di
3e16: 5e                 pop      si
3e17: 5d                 pop      bp
3e18: c3                 ret
3e19: 56                 push     si
3e1a: 833e840e03         cmp      word ptr [0xe84], 3
3e1f: 7c03               jl       0x3e24
3e21: e91101             jmp      0x3f35
3e24: be1100             mov      si, 0x11
3e27: e90301             jmp      0x3f2d
3e2a: 8bc6               mov      ax, si
3e2c: ba2800             mov      dx, 0x28
3e2f: f7ea               imul     dx
3e31: 8bd8               mov      bx, ax
3e33: 83bf9c0e13         cmp      word ptr [bx + 0xe9c], 0x13
3e38: 7403               je       0x3e3d
3e3a: e9ef00             jmp      0x3f2c
3e3d: 8bc6               mov      ax, si
3e3f: ba2800             mov      dx, 0x28
3e42: f7ea               imul     dx
3e44: 8bd8               mov      bx, ax
3e46: 83bf980e04         cmp      word ptr [bx + 0xe98], 4
3e4b: 7403               je       0x3e50
3e4d: e9dc00             jmp      0x3f2c
3e50: 8bc6               mov      ax, si
3e52: ba2800             mov      dx, 0x28
3e55: f7ea               imul     dx
3e57: 8bd8               mov      bx, ax
3e59: c787980e0900       mov      word ptr [bx + 0xe98], 9
3e5f: 8bc6               mov      ax, si
3e61: ba2800             mov      dx, 0x28
3e64: f7ea               imul     dx
3e66: 8bd8               mov      bx, ax
3e68: c787b20e8002       mov      word ptr [bx + 0xeb2], 0x280
3e6e: 8bc6               mov      ax, si
3e70: ba2800             mov      dx, 0x28
3e73: f7ea               imul     dx
3e75: 8bd8               mov      bx, ax
3e77: c787aa0e0100       mov      word ptr [bx + 0xeaa], 1
3e7d: 6a00               push     0
3e7f: 680080             push     0x8000
3e82: e89a10             call     0x4f1f
3e85: 99                 cdq
3e86: d1e0               shl      ax, 1
3e88: d1d2               rcl      dx, 1
3e8a: 52                 push     dx
3e8b: 50                 push     ax
3e8c: e87d0e             call     0x4d0c
3e8f: 50                 push     ax
3e90: 8bc6               mov      ax, si
3e92: ba2800             mov      dx, 0x28
3e95: f7ea               imul     dx
3e97: 8bd8               mov      bx, ax
3e99: 58                 pop      ax
3e9a: 8987a20e           mov      word ptr [bx + 0xea2], ax
3e9e: 6a00               push     0
3ea0: 680080             push     0x8000
3ea3: e87910             call     0x4f1f
3ea6: 99                 cdq
3ea7: 50                 push     ax
3ea8: 52                 push     dx
3ea9: 33d2               xor      dx, dx
3eab: b85100             mov      ax, 0x51
3eae: 59                 pop      cx
3eaf: 5b                 pop      bx
3eb0: e82810             call     0x4edb
3eb3: 52                 push     dx
3eb4: 50                 push     ax
3eb5: e8540e             call     0x4d0c
3eb8: 50                 push     ax
3eb9: 8bc6               mov      ax, si
3ebb: ba2800             mov      dx, 0x28
3ebe: f7ea               imul     dx
3ec0: 8bd8               mov      bx, ax
3ec2: 58                 pop      ax
3ec3: 89879c0e           mov      word ptr [bx + 0xe9c], ax
3ec7: 8bc6               mov      ax, si
3ec9: ba2800             mov      dx, 0x28
3ecc: f7ea               imul     dx
3ece: 8bd8               mov      bx, ax
3ed0: c787b60e2e00       mov      word ptr [bx + 0xeb6], 0x2e
3ed6: 6a00               push     0
3ed8: 680080             push     0x8000
3edb: e84110             call     0x4f1f
3ede: 99                 cdq
3edf: 50                 push     ax
3ee0: 52                 push     dx
3ee1: 33d2               xor      dx, dx
3ee3: b81400             mov      ax, 0x14
3ee6: 59                 pop      cx
3ee7: 5b                 pop      bx
3ee8: e8f00f             call     0x4edb
3eeb: 52                 push     dx
3eec: 50                 push     ax
3eed: e81c0e             call     0x4d0c
3ef0: bafbff             mov      dx, 0xfffb
3ef3: 2bd0               sub      dx, ax
3ef5: 8bc6               mov      ax, si
3ef7: bb2800             mov      bx, 0x28
3efa: 52                 push     dx
3efb: f7eb               imul     bx
3efd: 8bd8               mov      bx, ax
3eff: 58                 pop      ax
3f00: 89879a0e           mov      word ptr [bx + 0xe9a], ax
3f04: 8bc6               mov      ax, si
3f06: ba2800             mov      dx, 0x28
3f09: f7ea               imul     dx
3f0b: 8b163613           mov      dx, word ptr [0x1336]
3f0f: 8bd8               mov      bx, ax
3f11: 8997bc0e           mov      word ptr [bx + 0xebc], dx
3f15: 8bc6               mov      ax, si
3f17: ba2800             mov      dx, 0x28
3f1a: f7ea               imul     dx
3f1c: 8b163813           mov      dx, word ptr [0x1338]
3f20: 8bd8               mov      bx, ax
3f22: 8997be0e           mov      word ptr [bx + 0xebe], dx
3f26: ff06840e           inc      word ptr [0xe84]
3f2a: eb09               jmp      0x3f35
3f2c: 46                 inc      si
3f2d: 83fe1b             cmp      si, 0x1b
3f30: 7d03               jge      0x3f35
3f32: e9f5fe             jmp      0x3e2a
3f35: 5e                 pop      si
3f36: c3                 ret
3f37: 55                 push     bp
3f38: 8bec               mov      bp, sp
3f3a: 56                 push     si
3f3b: 57                 push     di
3f3c: 8b7604             mov      si, word ptr [bp + 4]
3f3f: 8bc6               mov      ax, si
3f41: ba2800             mov      dx, 0x28
3f44: f7ea               imul     dx
3f46: 8bd8               mov      bx, ax
3f48: 8b87aa0e           mov      ax, word ptr [bx + 0xeaa]
3f4c: 50                 push     ax
3f4d: 8bc6               mov      ax, si
3f4f: ba2800             mov      dx, 0x28
3f52: f7ea               imul     dx
3f54: 8bd8               mov      bx, ax
3f56: 58                 pop      ax
3f57: 01879a0e           add      word ptr [bx + 0xe9a], ax
3f5b: 833e7c0e00         cmp      word ptr [0xe7c], 0
3f60: 7503               jne      0x3f65
3f62: e9d200             jmp      0x4037
3f65: a17c0e             mov      ax, word ptr [0xe7c]
3f68: ba2800             mov      dx, 0x28
3f6b: f7ea               imul     dx
3f6d: 8bd8               mov      bx, ax
3f6f: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
3f73: 50                 push     ax
3f74: 8bc6               mov      ax, si
3f76: ba2800             mov      dx, 0x28
3f79: f7ea               imul     dx
3f7b: 8bd8               mov      bx, ax
3f7d: 58                 pop      ax
3f7e: 2b879a0e           sub      ax, word ptr [bx + 0xe9a]
3f82: 3d0100             cmp      ax, 1
3f85: 7e03               jle      0x3f8a
3f87: e9ad00             jmp      0x4037
3f8a: a17c0e             mov      ax, word ptr [0xe7c]
3f8d: ba2800             mov      dx, 0x28
3f90: f7ea               imul     dx
3f92: 8bd8               mov      bx, ax
3f94: 83bf9a0e00         cmp      word ptr [bx + 0xe9a], 0
3f99: 7f03               jg       0x3f9e
3f9b: e99900             jmp      0x4037
3f9e: a17c0e             mov      ax, word ptr [0xe7c]
3fa1: ba2800             mov      dx, 0x28
3fa4: f7ea               imul     dx
3fa6: 8bd8               mov      bx, ax
3fa8: 83bf980e08         cmp      word ptr [bx + 0xe98], 8
3fad: 7403               je       0x3fb2
3faf: e98500             jmp      0x4037
3fb2: 8bc6               mov      ax, si
3fb4: ba2800             mov      dx, 0x28
3fb7: f7ea               imul     dx
3fb9: 8bd8               mov      bx, ax
3fbb: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
3fbf: 40                 inc      ax
3fc0: 50                 push     ax
3fc1: a17c0e             mov      ax, word ptr [0xe7c]
3fc4: ba2800             mov      dx, 0x28
3fc7: f7ea               imul     dx
3fc9: 8bd8               mov      bx, ax
3fcb: 58                 pop      ax
3fcc: 3b879c0e           cmp      ax, word ptr [bx + 0xe9c]
3fd0: 7c65               jl       0x4037
3fd2: 8bc6               mov      ax, si
3fd4: ba2800             mov      dx, 0x28
3fd7: f7ea               imul     dx
3fd9: 50                 push     ax
3fda: a17c0e             mov      ax, word ptr [0xe7c]
3fdd: ba2800             mov      dx, 0x28
3fe0: f7ea               imul     dx
3fe2: 8bd8               mov      bx, ax
3fe4: 8b879c0e           mov      ax, word ptr [bx + 0xe9c]
3fe8: 051000             add      ax, 0x10
3feb: 5b                 pop      bx
3fec: 39879c0e           cmp      word ptr [bx + 0xe9c], ax
3ff0: 7d45               jge      0x4037
3ff2: 6a01               push     1
3ff4: 68aa00             push     0xaa
3ff7: e8e101             call     0x41db
3ffa: 83c404             add      sp, 4
3ffd: 8bc6               mov      ax, si
3fff: ba2800             mov      dx, 0x28
4002: f7ea               imul     dx
4004: 8bd8               mov      bx, ax
4006: 8b87b20e           mov      ax, word ptr [bx + 0xeb2]
400a: 50                 push     ax
400b: 8bc6               mov      ax, si
400d: ba2800             mov      dx, 0x28
4010: f7ea               imul     dx
4012: 8bd8               mov      bx, ax
4014: 58                 pop      ax
4015: 89879a0e           mov      word ptr [bx + 0xe9a], ax
4019: 6a00               push     0
401b: 6a02               push     2
401d: ff367e13           push     word ptr [0x137e]
4021: ff367c13           push     word ptr [0x137c]
4025: e8e40c             call     0x4d0c
4028: 89167e13           mov      word ptr [0x137e], dx
402c: a37c13             mov      word ptr [0x137c], ax
402f: 6a01               push     1
4031: e8c1ec             call     0x2cf5
4034: 83c402             add      sp, 2
4037: 8bc6               mov      ax, si
4039: ba2800             mov      dx, 0x28
403c: f7ea               imul     dx
403e: 8bd8               mov      bx, ax
4040: 83bfb60e33         cmp      word ptr [bx + 0xeb6], 0x33
4045: 7d4e               jge      0x4095
4047: 8bc6               mov      ax, si
4049: ba2800             mov      dx, 0x28
404c: f7ea               imul     dx
404e: 8bd8               mov      bx, ax
4050: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
4054: ff87b60e           inc      word ptr [bx + 0xeb6]
4058: d1e7               shl      di, 1
405a: 8b85da12           mov      ax, word ptr [di + 0x12da]
405e: 50                 push     ax
405f: 8bc6               mov      ax, si
4061: ba2800             mov      dx, 0x28
4064: f7ea               imul     dx
4066: 8bd8               mov      bx, ax
4068: 58                 pop      ax
4069: 8987bc0e           mov      word ptr [bx + 0xebc], ax
406d: 8bc6               mov      ax, si
406f: ba2800             mov      dx, 0x28
4072: f7ea               imul     dx
4074: 8bd8               mov      bx, ax
4076: 8bbfb60e           mov      di, word ptr [bx + 0xeb6]
407a: ff87b60e           inc      word ptr [bx + 0xeb6]
407e: d1e7               shl      di, 1
4080: 8b85da12           mov      ax, word ptr [di + 0x12da]
4084: 50                 push     ax
4085: 8bc6               mov      ax, si
4087: ba2800             mov      dx, 0x28
408a: f7ea               imul     dx
408c: 8bd8               mov      bx, ax
408e: 58                 pop      ax
408f: 8987be0e           mov      word ptr [bx + 0xebe], ax
4093: eb31               jmp      0x40c6
4095: 8bc6               mov      ax, si
4097: ba2800             mov      dx, 0x28
409a: f7ea               imul     dx
409c: 8bd8               mov      bx, ax
409e: c787b60e2e00       mov      word ptr [bx + 0xeb6], 0x2e
40a4: 8bc6               mov      ax, si
40a6: ba2800             mov      dx, 0x28
40a9: f7ea               imul     dx
40ab: 8b163613           mov      dx, word ptr [0x1336]
40af: 8bd8               mov      bx, ax
40b1: 8997bc0e           mov      word ptr [bx + 0xebc], dx
40b5: 8bc6               mov      ax, si
40b7: ba2800             mov      dx, 0x28
40ba: f7ea               imul     dx
40bc: 8b163813           mov      dx, word ptr [0x1338]
40c0: 8bd8               mov      bx, ax
40c2: 8997be0e           mov      word ptr [bx + 0xebe], dx
40c6: 8bc6               mov      ax, si
40c8: ba2800             mov      dx, 0x28
40cb: f7ea               imul     dx
40cd: 8bd8               mov      bx, ax
40cf: 8b879a0e           mov      ax, word ptr [bx + 0xe9a]
40d3: 50                 push     ax
40d4: 8bc6               mov      ax, si
40d6: ba2800             mov      dx, 0x28
40d9: f7ea               imul     dx
40db: 8bd8               mov      bx, ax
40dd: 58                 pop      ax
40de: 3b87b20e           cmp      ax, word ptr [bx + 0xeb2]
40e2: 7d03               jge      0x40e7
40e4: e98000             jmp      0x4167
40e7: 8bc6               mov      ax, si
40e9: ba2800             mov      dx, 0x28
40ec: f7ea               imul     dx
40ee: 8bd8               mov      bx, ax
40f0: c787980e0400       mov      word ptr [bx + 0xe98], 4
40f6: 8bc6               mov      ax, si
40f8: ba2800             mov      dx, 0x28
40fb: f7ea               imul     dx
40fd: 8bd8               mov      bx, ax
40ff: c787b60e1800       mov      word ptr [bx + 0xeb6], 0x18
4105: 8bc6               mov      ax, si
4107: ba2800             mov      dx, 0x28
410a: f7ea               imul     dx
410c: 8b160a13           mov      dx, word ptr [0x130a]
4110: 8bd8               mov      bx, ax
4112: 8997bc0e           mov      word ptr [bx + 0xebc], dx
4116: 8bc6               mov      ax, si
4118: ba2800             mov      dx, 0x28
411b: f7ea               imul     dx
411d: 8b160c13           mov      dx, word ptr [0x130c]
4121: 8bd8               mov      bx, ax
4123: 8997be0e           mov      word ptr [bx + 0xebe], dx
4127: 8bc6               mov      ax, si
4129: ba2800             mov      dx, 0x28
412c: f7ea               imul     dx
412e: 8bd8               mov      bx, ax
4130: c7879a0edf01       mov      word ptr [bx + 0xe9a], 0x1df
4136: 8bc6               mov      ax, si
4138: ba2800             mov      dx, 0x28
413b: f7ea               imul     dx
413d: 8bd8               mov      bx, ax
413f: c7879c0e1300       mov      word ptr [bx + 0xe9c], 0x13
4145: 8bc6               mov      ax, si
4147: ba2800             mov      dx, 0x28
414a: f7ea               imul     dx
414c: 8bd8               mov      bx, ax
414e: c787aa0e0000       mov      word ptr [bx + 0xeaa], 0
4154: 8bc6               mov      ax, si
4156: ba2800             mov      dx, 0x28
4159: f7ea               imul     dx
415b: 8bd8               mov      bx, ax
415d: c787a20e0000       mov      word ptr [bx + 0xea2], 0
4163: ff0e840e           dec      word ptr [0xe84]
4167: 5f                 pop      di
4168: 5e                 pop      si
4169: 5d                 pop      bp
416a: c3                 ret

random
4f0e: 55                 push     bp
4f0f: 8bec               mov      bp, sp
4f11: 8b4604             mov      ax, word ptr [bp + 4]
4f14: c7064a0c0000       mov      word ptr [0xc4a], 0
4f1a: a3480c             mov      word ptr [0xc48], ax
4f1d: 5d                 pop      bp
4f1e: c3                 ret
4f1f: 8b0e4a0c           mov      cx, word ptr [0xc4a]
4f23: 8b1e480c           mov      bx, word ptr [0xc48]
4f27: ba5a01             mov      dx, 0x15a
4f2a: b8354e             mov      ax, 0x4e35
4f2d: e8abff             call     0x4edb
4f30: 050100             add      ax, 1
4f33: 83d200             adc      dx, 0
4f36: 89164a0c           mov      word ptr [0xc4a], dx
4f3a: a3480c             mov      word ptr [0xc48], ax
4f3d: a14a0c             mov      ax, word ptr [0xc4a]
4f40: 99                 cdq
4f41: 25ff7f             and      ax, 0x7fff
4f44: c3                 ret
