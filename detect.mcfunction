scoreboard players set @s mc_color -1
execute if block ~ ~ ~ minecraft:white_candle run scoreboard players set @s mc_color 0
execute if block ~ ~ ~ minecraft:orange_candle run scoreboard players set @s mc_color 1
execute if block ~ ~ ~ minecraft:magenta_candle run scoreboard players set @s mc_color 2
execute if block ~ ~ ~ minecraft:light_blue_candle run scoreboard players set @s mc_color 3
execute if block ~ ~ ~ minecraft:yellow_candle run scoreboard players set @s mc_color 4
execute if block ~ ~ ~ minecraft:lime_candle run scoreboard players set @s mc_color 5
execute if block ~ ~ ~ minecraft:pink_candle run scoreboard players set @s mc_color 6
execute if block ~ ~ ~ minecraft:gray_candle run scoreboard players set @s mc_color 7
execute if block ~ ~ ~ minecraft:light_gray_candle run scoreboard players set @s mc_color 8
execute if block ~ ~ ~ minecraft:cyan_candle run scoreboard players set @s mc_color 9
execute if block ~ ~ ~ minecraft:purple_candle run scoreboard players set @s mc_color 10
execute if block ~ ~ ~ minecraft:blue_candle run scoreboard players set @s mc_color 11
execute if block ~ ~ ~ minecraft:brown_candle run scoreboard players set @s mc_color 12
execute if block ~ ~ ~ minecraft:green_candle run scoreboard players set @s mc_color 13
execute if block ~ ~ ~ minecraft:red_candle run scoreboard players set @s mc_color 14
execute if block ~ ~ ~ minecraft:black_candle run scoreboard players set @s mc_color 15
execute if block ~ ~ ~ minecraft:candle run scoreboard players set @s mc_color 16
scoreboard players set @s mc_count 0
execute if block ~ ~ ~ #mixedcandles:candles[candles=1] run scoreboard players set @s mc_count 1
execute if block ~ ~ ~ #mixedcandles:candles[candles=2] run scoreboard players set @s mc_count 2
execute if block ~ ~ ~ #mixedcandles:candles[candles=3] run scoreboard players set @s mc_count 3
execute if block ~ ~ ~ #mixedcandles:candles[candles=4] run scoreboard players set @s mc_count 4
execute if score @s mc_color matches 0.. if score @s mc_count matches 1..4 unless entity @e[type=minecraft:interaction,tag=mc_root,distance=..0.2] run function mixedcandles:create
