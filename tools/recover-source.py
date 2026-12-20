#!/usr/bin/env python3
"""Reproduce the code/table evidence from the shipped NE executable (Capstone)."""
import hashlib
import json
import struct
from pathlib import Path
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

root = Path(__file__).resolve().parents[1]
blob = (root / 'original/SINKSUB.EXE').read_bytes()
ne = struct.unpack_from('<I', blob, 0x3c)[0]
assert blob[ne:ne + 2] == b'NE'
align = struct.unpack_from('<H', blob, ne + 0x32)[0]
table = ne + struct.unpack_from('<H', blob, ne + 0x22)[0]
segments = []
for index in range(2):
    offset, length, _, _ = struct.unpack_from('<4H', blob, table + index * 8)
    segments.append(blob[offset << align:(offset << align) + length])
levels = [list(struct.unpack_from('<5h', segments[1], 0x25a + i * 10)) for i in range(1, 21)]
(root / 'src/levels.json').write_text(json.dumps(levels, indent=2) + '\n')
ranges = {
    'timers': (0xe2b, 0xe8c), 'keyboard': (0x13a2, 0x154f),
    'level_completion': (0x18d6, 0x1929), 'timer_dispatch': (0x1ae3, 0x1cb1),
    'object_initialization': (0x1e8c, 0x2265), 'submarine_update': (0x2265, 0x2686),
    'boat_update': (0x2686, 0x2740), 'bomb_update': (0x2740, 0x2a86),
    'explosion_score_reload': (0x2a86, 0x2cf5), 'level_setup': (0x303f, 0x30d3),
    'mine_update_reload': (0x3118, 0x3392), 'submarine_spawn': (0x342d, 0x367f),
    'boat_death': (0x367f, 0x36e3), 'plane_and_birds': (0x3b56, 0x416b),
    'random': (0x4f0e, 0x4f45),
}
cs = Cs(CS_ARCH_X86, CS_MODE_16)
lines = ['SINKSUB.EXE SHA256 ' + hashlib.sha256(blob).hexdigest(),
         'Addresses are segment 1 offsets; file offset = address + 0x0a00.',
         'Unresolved far calls are NE import relocations, not literal runtime destinations.', '']
for name, (start, end) in ranges.items():
    lines.append('\n' + name)
    for inst in cs.disasm(segments[0][start:end], start):
        lines.append(f'{inst.address:04x}: {inst.bytes.hex():18s} {inst.mnemonic:8s} {inst.op_str}'.rstrip())
(root / 'docs/reverse-engineering/evidence.asm').write_text('\n'.join(lines) + '\n')
print('Recovered 20 level rows and annotated code ranges.')
