scoreboard players add @s mc_count 1
execute if score @s mc_count matches 2 run function mixedcandles:place/2
execute if score @s mc_count matches 3 run function mixedcandles:place/3
execute if score @s mc_count matches 4 run function mixedcandles:place/4
execute if score @s mc_count matches 5 run function mixedcandles:place/5
execute if score @s mc_count matches 6 run function mixedcandles:place/6
execute if score @s mc_hover matches 1 run function mixedcandles:hover_pose
execute unless score @s mc_hover matches 1 run function mixedcandles:layout
