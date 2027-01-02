execute as @e[type=minecraft:marker,tag=mc_piece,distance=..0.2] at @s run function mixedcandles:refund
kill @e[type=minecraft:marker,tag=mc_piece,distance=..0.2]
kill @e[type=minecraft:block_display,tag=mc_display,distance=..0.2]
execute if block ~ ~ ~ minecraft:light run setblock ~ ~ ~ minecraft:air
playsound minecraft:entity.vex.death hostile @a[distance=..12] ~ ~ ~ 0.48 0.85
playsound minecraft:block.amethyst_block.chime block @a[distance=..12] ~ ~ ~ 0.75 1.15
playsound minecraft:block.candle.break block @a[distance=..12] ~ ~ ~ 0.95 1
kill @s
