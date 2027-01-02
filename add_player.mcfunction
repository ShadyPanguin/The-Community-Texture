scoreboard players set @s mc_color -1
execute if items entity @s weapon.mainhand minecraft:white_candle run scoreboard players set @s mc_color 0
execute if items entity @s weapon.mainhand minecraft:orange_candle run scoreboard players set @s mc_color 1
execute if items entity @s weapon.mainhand minecraft:magenta_candle run scoreboard players set @s mc_color 2
execute if items entity @s weapon.mainhand minecraft:light_blue_candle run scoreboard players set @s mc_color 3
execute if items entity @s weapon.mainhand minecraft:yellow_candle run scoreboard players set @s mc_color 4
execute if items entity @s weapon.mainhand minecraft:lime_candle run scoreboard players set @s mc_color 5
execute if items entity @s weapon.mainhand minecraft:pink_candle run scoreboard players set @s mc_color 6
execute if items entity @s weapon.mainhand minecraft:gray_candle run scoreboard players set @s mc_color 7
execute if items entity @s weapon.mainhand minecraft:light_gray_candle run scoreboard players set @s mc_color 8
execute if items entity @s weapon.mainhand minecraft:cyan_candle run scoreboard players set @s mc_color 9
execute if items entity @s weapon.mainhand minecraft:purple_candle run scoreboard players set @s mc_color 10
execute if items entity @s weapon.mainhand minecraft:blue_candle run scoreboard players set @s mc_color 11
execute if items entity @s weapon.mainhand minecraft:brown_candle run scoreboard players set @s mc_color 12
execute if items entity @s weapon.mainhand minecraft:green_candle run scoreboard players set @s mc_color 13
execute if items entity @s weapon.mainhand minecraft:red_candle run scoreboard players set @s mc_color 14
execute if items entity @s weapon.mainhand minecraft:black_candle run scoreboard players set @s mc_color 15
execute if items entity @s weapon.mainhand minecraft:candle run scoreboard players set @s mc_color 16
execute if score @s mc_color matches 0.. run function mixedcandles:consume
