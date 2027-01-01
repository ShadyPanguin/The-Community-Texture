# Minecraft-style texture organization

This is a non-destructive migration plan for Development. Do not delete existing PNGs or change gallery paths until copied files are verified.

## Destination paths
- `black_concrete.png` -> `textures/block/black_concrete.png`
- `turtle_egg (1).png` -> `textures/block/turtle_egg.png` (check duplicate)
- `turtle_egg_slightly_cracked.png`, `turtle_egg_very_cracked.png` -> `textures/block/`
- `carrot_on_a_stick.png`, `turtle_helmet.png`, `turtle_scute.png` -> `textures/item/`
- `big_sea_turtle.png` -> `textures/entity/turtle/big_sea_turtle.png`
- `wither.png` -> `textures/entity/wither/wither.png`
- `diamond.png`, `emerald.png`, `gold.png` -> `textures/entity/villager/profession_level/`
- `elytra.png`, `turtle_layer_1.png` -> `textures/entity/equipment/` (validate exact version paths)
- `clouds.png`, `rain-.png` -> `textures/environment/` (clouds already exists in that folder)
- `pigscene.png` -> `textures/painting/pigscene.png`

Keep `null.png` and `pigscene - Copy.png` out of the new texture collection. Retain their original files until cleanup is verified. Compare root turtle.png and turtle_egg.png against existing nested copies before removing anything. Keep HTML, JavaScript, models, and logo outside the texture folder.

## Safe migration
1. Copy original PNG binaries into new paths, retaining originals.
2. Verify each copied binary's SHA or file hash.
3. Update `textures.json`, viewer URLs, and any other references together.
4. Test gallery images, generated resource pack, and 3D viewers.
5. Remove obsolete originals only after successful tests.
