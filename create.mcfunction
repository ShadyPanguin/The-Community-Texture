scoreboard players operation #chosen mc_color = @s mc_color
scoreboard players operation #amount mc_count = @s mc_count
scoreboard players add #next mc_uid 1
summon minecraft:interaction ~ ~ ~ {Tags:["mc_root"],width:0.95f,height:0.9f,response:1b}
execute as @e[type=minecraft:interaction,tag=mc_root,distance=..0.2,limit=1] run scoreboard players operation @s mc_uid = #next mc_uid
execute as @e[type=minecraft:interaction,tag=mc_root,distance=..0.2,limit=1] run scoreboard players operation @s mc_count = #amount mc_count
setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:interaction,tag=mc_root,distance=..0.2,limit=1] at @s run function mixedcandles:seed
playsound minecraft:block.beehive.shear block @a[distance=..12] ~ ~ ~ 0.95 1.12
playsound minecraft:block.amethyst_block.resonate block @a[distance=..12] ~ ~ ~ 0.70 1.25
