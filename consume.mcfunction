scoreboard players operation #chosen mc_color = @s mc_color
execute as @e[type=minecraft:interaction,tag=mc_root,distance=..0.2,limit=1,scores={mc_count=..5}] at @s run function mixedcandles:consume_root
