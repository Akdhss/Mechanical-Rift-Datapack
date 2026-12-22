# Runs as the new Fallen.
scoreboard players operation @s mr_boss_id = #slot mr_boss_tmp
execute if score #mr_spawn mr_difficulty matches 1 run attribute @s max_health modifier add boss_max_health 6 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 2 run attribute @s max_health modifier add boss_max_health 10 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 3 run attribute @s max_health modifier add boss_max_health 14 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 4 run attribute @s max_health modifier add boss_max_health 18 add_multiplied_total
execute if score #tierb mr_scale_tmp matches 1.. run function mr_b:boss/endless_hp with storage mr_b:scale calc
attribute @s scale base set 0.95
data modify entity @s Health set value 1000f
effect give @s glowing infinite 0 true
effect give @s slowness infinite 0 true
effect give @s resistance infinite 0 true
execute store result score @s mr_wave_loc_random run random value 1..4
execute if score @s mr_wave_loc_random matches 1 run tag @s add enemy_spawn_1
execute if score @s mr_wave_loc_random matches 2 run tag @s add enemy_spawn_2
execute if score @s mr_wave_loc_random matches 3 run tag @s add enemy_spawn_3
execute if score @s mr_wave_loc_random matches 4 run tag @s add enemy_spawn_4
function mr_b:enemy_wave/spawn/start
tag @s remove spawning
function mr_b:boss/boss_ult_thresh
