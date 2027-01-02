scoreboard players set @s mc_lit 0
execute if block ~ ~ ~ minecraft:light run setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:block_display,tag=mc_display,distance=..0.2] run data modify entity @s block_state.properties.lit set value "false"
