scoreboard players remove @s mc_f1 1
execute if score @s mc_f1 matches ..0 run particle minecraft:small_flame ~-0.3138 ~0.86500 ~-0.1020 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f1 matches ..0 store result score @s mc_f1 run random value 7..21
scoreboard players remove @s mc_f2 1
execute if score @s mc_f2 matches ..0 run particle minecraft:small_flame ~-0.1940 ~0.80250 ~0.2670 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f2 matches ..0 store result score @s mc_f2 run random value 8..23
scoreboard players remove @s mc_f3 1
execute if score @s mc_f3 matches ..0 run particle minecraft:small_flame ~0.1940 ~0.74000 ~0.2670 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f3 matches ..0 store result score @s mc_f3 run random value 9..25
scoreboard players remove @s mc_f4 1
execute if score @s mc_f4 matches ..0 run particle minecraft:small_flame ~0.3138 ~0.80250 ~-0.1020 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f4 matches ..0 store result score @s mc_f4 run random value 10..27
scoreboard players remove @s mc_f5 1
execute if score @s mc_f5 matches ..0 run particle minecraft:small_flame ~0.0000 ~0.86500 ~-0.3300 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f5 matches ..0 store result score @s mc_f5 run random value 11..29
scoreboard players remove @s mc_f6 1
execute if score @s mc_f6 matches ..0 run particle minecraft:small_flame ~0.0000 ~0.80250 ~0.0000 0.009 0.012 0.009 0.001 2 normal
execute if score @s mc_f6 matches ..0 store result score @s mc_f6 run random value 12..31
