# Runs as player_spawn. Uses the existing Run / Modifier Settings toggle pattern.
execute if score @s mr_player_misc_setting_7 matches 1 run return run scoreboard players reset @s mr_player_misc_setting_7
scoreboard players set @s mr_player_misc_setting_7 1
