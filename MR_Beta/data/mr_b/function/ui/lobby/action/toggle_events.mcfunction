# Runs as the player_spawn marker. Flips mr_player_misc_setting_1 between 0 and 1.
execute if score #mr_spawn mr_player_misc_setting_1 matches 1 run return run scoreboard players reset #mr_spawn mr_player_misc_setting_1
scoreboard players set #mr_spawn mr_player_misc_setting_1 1
