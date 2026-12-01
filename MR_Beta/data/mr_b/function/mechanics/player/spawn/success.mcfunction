$execute at @s run tp @n[tag=player_relocate] ~$(x) ~$(y) ~$(z) 

scoreboard players add .distance global_range 500

execute as @n[tag=player_relocate] at @s run function mr_b:general/camera_cutscene/spawn_check

tag @n[tag=player_relocate] remove player_relocate

