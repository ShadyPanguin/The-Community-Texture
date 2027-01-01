#!/usr/bin/env python3
"""Run at repository root: python3 scripts/organize-textures.py
Copies PNGs into Minecraft-style folders, rewrites references, and checks copies.
Original files are intentionally retained until the site is tested.
"""
from pathlib import Path
import hashlib
import json
import re
import shutil

ROOT = Path(__file__).resolve().parents[1]
MOVES = {
    'black_concrete.png': 'textures/block/black_concrete.png',
    'turtle_egg (1).png': 'textures/block/turtle_egg.png',
    'turtle_egg_slightly_cracked.png': 'textures/block/turtle_egg_slightly_cracked.png',
    'turtle_egg_very_cracked.png': 'textures/block/turtle_egg_very_cracked.png',
    'carrot_on_a_stick.png': 'textures/item/carrot_on_a_stick.png',
    'turtle_helmet.png': 'textures/item/turtle_helmet.png',
    'turtle_scute.png': 'textures/item/turtle_scute.png',
    'big_sea_turtle.png': 'textures/entity/turtle/big_sea_turtle.png',
    'wither.png': 'textures/entity/wither/wither.png',
    'diamond.png': 'textures/entity/villager/profession_level/diamond.png',
    'emerald.png': 'textures/entity/villager/profession_level/emerald.png',
    'gold.png': 'textures/entity/villager/profession_level/gold.png',
    'elytra.png': 'textures/entity/equipment/elytra.png',
    'turtle_layer_1.png': 'textures/entity/equipment/turtle_layer_1.png',
    'clouds.png': 'textures/environment/clouds.png',
    'rain-.png': 'textures/environment/rain.png',
    'pigscene.png': 'textures/painting/pigscene.png',
    'textures/items/carrot_on_a_stick.png': 'textures/item/carrot_on_a_stick.png',
    'textures/items/turtle_egg.png': 'textures/item/turtle_egg.png',
    'textures/items/turtle_helmet.png': 'textures/item/turtle_helmet.png',
    'textures/items/turtle_scute.png': 'textures/item/turtle_scute.png',
    'textures/items/turtle_helmet_layer_0.png': 'textures/entity/equipment/turtle_helmet_layer_0.png',
    'textures/entities/turtle.png': 'textures/entity/turtle/big_sea_turtle.png',
    'textures/entities/diamond.png': 'textures/entity/villager/profession_level/diamond.png',
    'textures/entities/emerald.png': 'textures/entity/villager/profession_level/emerald.png',
    'textures/entities/gold.png': 'textures/entity/villager/profession_level/gold.png',
}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

# Prefer existing nested source for existing gallery items. Never overwrite
# different artwork at a destination, and never delete a source.
for old, new in MOVES.items():
    src, dst = ROOT / old, ROOT / new
    if not src.is_file():
        print('SKIP missing:', old)
        continue
    if dst.exists():
        if digest(src) != digest(dst):
            print('CONFLICT, retained both:', old, '->', new)
        continue
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
    assert digest(src) == digest(dst)
    print('COPIED:', old, '->', new)

# Only redirect references when the new copy has identical contents.
def resolved(old):
    new = MOVES.get(old)
    if not new:
        return old
    src, dst = ROOT / old, ROOT / new
    return new if src.is_file() and dst.is_file() and digest(src) == digest(dst) else old

cfg = ROOT / 'textures.json'
if cfg.exists():
    data = json.loads(cfg.read_text(encoding='utf-8'))
    for entry in data.get('textures', []):
        entry['preview'] = resolved(entry.get('preview', ''))
        for f in entry.get('files', []):
            f['source'] = resolved(f.get('source', ''))
        if entry.get('id') in ('new-wither-painting', 'new-wither-entity'):
            entry.update(id='new-wither-entity', name='Wither', category='Entities', description='Custom Wither mob texture.')
            for f in entry.get('files', []):
                f['target'] = 'assets/minecraft/textures/entity/wither/wither.png'
    cfg.write_text(json.dumps(data, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    print('UPDATED textures.json')

# The 3D viewers use root-relative URLs from their current HTML locations.
for viewer, old, new in [('wither-model-viewer.html', 'wither.png', 'textures/entity/wither/wither.png'),
                         ('turtle-model-viewer.html', 'textures/entities/turtle.png', 'textures/entity/turtle/big_sea_turtle.png')]:
    path = ROOT / viewer
    if path.exists() and resolved(old) == new:
        text = path.read_text(encoding='utf-8')
        path.write_text(text.replace("'" + old + "'", "'" + new + "'"), encoding='utf-8')

print('Done. Originals retained. Verify previews, pack ZIP, and viewers before deleting duplicates.')
