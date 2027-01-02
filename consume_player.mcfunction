scoreboard players set #taken mc_count 0
execute if score @s mc_color matches 0 store result score #taken mc_count run clear @s minecraft:white_candle 1
execute if score @s mc_color matches 1 store result score #taken mc_count run clear @s minecraft:orange_candle 1
execute if score @s mc_color matches 2 store result score #taken mc_count run clear @s minecraft:magenta_candle 1
execute if score @s mc_color matches 3 store result score #taken mc_count run clear @s minecraft:light_blue_candle 1
execute if score @s mc_color matches 4 store result score #taken mc_count run clear @s minecraft:yellow_candle 1
execute if score @s mc_color matches 5 store result score #taken mc_count run clear @s minecraft:lime_candle 1
execute if score @s mc_color matches 6 store result score #taken mc_count run clear @s minecraft:pink_candle 1
execute if score @s mc_color matches 7 store result score #taken mc_count run clear @s minecraft:gray_candle 1
execute if score @s mc_color matches 8 store result score #taken mc_count run clear @s minecraft:light_gray_candle 1
execute if score @s mc_color matches 9 store result score #taken mc_count run clear @s minecraft:cyan_candle 1
execute if score @s mc_color matches 10 store result score #taken mc_count run clear @s minecraft:purple_candle 1
execute if score @s mc_color matches 11 store result score #taken mc_count run clear @s minecraft:blue_candle 1
execute if score @s mc_color matches 12 store result score #taken mc_count run clear @s minecraft:brown_candle 1
execute if score @s mc_color matches 13 store result score #taken mc_count run clear @s minecraft:green_candle 1
execute if score @s mc_color matches 14 store result score #taken mc_count run clear @s minecraft:red_candle 1
execute if score @s mc_color matches 15 store result score #taken mc_count run clear @s minecraft:black_candle 1
execute if score @s mc_color matches 16 store result score #taken mc_count run clear @s minecraft:candle 1
execute if score #taken mc_count matches 1 as @e[type=minecraft:interaction,tag=mc_root,distance=..0.2,limit=1] at @s run function mixedcandles:added
