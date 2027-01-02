execute store result score #root_x mc_axis run data get entity @s Pos[0] 100
execute store result score #root_z mc_axis run data get entity @s Pos[2] 100
scoreboard players operation #player_x mc_axis -= #root_x mc_axis
scoreboard players operation #player_z mc_axis -= #root_z mc_axis
execute if score #player_x mc_axis matches ..-1 run scoreboard players operation #player_x mc_axis *= #minus mc_axis
execute if score #player_z mc_axis matches ..-1 run scoreboard players operation #player_z mc_axis *= #minus mc_axis
scoreboard players set @s mc_axis 0
execute if score #player_x mc_axis > #player_z mc_axis run scoreboard players set @s mc_axis 1
