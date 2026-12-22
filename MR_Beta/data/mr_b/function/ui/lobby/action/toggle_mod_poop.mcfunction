# Runs as player_spawn. Uses the existing Run / Modifier Settings toggle pattern.
execute if score #mr_spawn mr_player_misc_setting_6 matches 1 run return run scoreboard players reset #mr_spawn mr_player_misc_setting_6
scoreboard players set #mr_spawn mr_player_misc_setting_6 1
