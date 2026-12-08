# Nullification assigns a silence trait to a tier-dependent share of newly spawned enemies.
execute store result score @s mr_enemy_silence_spawn_random run random value 1..100
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_8 matches 1 if score @s mr_enemy_silence_spawn_random matches 1..25 run tag @s add mr_silencer
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_8 matches 2 if score @s mr_enemy_silence_spawn_random matches 1..35 run tag @s add mr_silencer
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_8 matches 3 if score @s mr_enemy_silence_spawn_random matches 1..45 run tag @s add mr_silencer
