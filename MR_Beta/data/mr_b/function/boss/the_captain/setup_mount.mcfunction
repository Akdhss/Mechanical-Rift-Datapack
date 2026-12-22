# Runs as the new Captain's ravager: size, spawn location.
attribute @s scale base set 0.85
execute store result score @s mr_wave_loc_random run random value 1..4
execute if score @s mr_wave_loc_random matches 1 run tag @s add enemy_spawn_1
execute if score @s mr_wave_loc_random matches 2 run tag @s add enemy_spawn_2
execute if score @s mr_wave_loc_random matches 3 run tag @s add enemy_spawn_3
execute if score @s mr_wave_loc_random matches 4 run tag @s add enemy_spawn_4
function mr_b:enemy_wave/spawn/start
