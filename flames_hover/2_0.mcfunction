scoreboard players remove @s mc_f1 1
execute if score @s mc_f1 matches ..0 run particle minecraft:small_flame ~0.0000 ~0.74000 ~-0.3300 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f1 matches ..0 store result score @s mc_f1 run random value 7..21
scoreboard players remove @s mc_f2 1
execute if score @s mc_f2 matches ..0 run particle minecraft:small_flame ~0.0000 ~0.80250 ~0.0000 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f2 matches ..0 store result score @s mc_f2 run random value 8..23
