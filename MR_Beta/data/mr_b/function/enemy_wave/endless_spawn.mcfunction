# Fixed spawn interval; Onslaught tiers increase the queued batch size.
execute if score #mr_spawn mr_player_misc_setting_2 matches 1 run scoreboard players add #mr_spawn mr_enemy_spawn 20
execute if score #mr_spawn mr_player_misc_setting_2 matches 2 run scoreboard players add #mr_spawn mr_enemy_spawn 30
execute if score #mr_spawn mr_player_misc_setting_2 matches 3 run scoreboard players add #mr_spawn mr_enemy_spawn 40
execute if score #mr_spawn mr_player_misc_setting_2 matches 0 run scoreboard players add #mr_spawn mr_enemy_spawn 10
