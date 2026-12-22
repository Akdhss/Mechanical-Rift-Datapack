# Cycles Risk Contract 9 once, then recalculates the shared Risk Score.
scoreboard players add #mr_spawn mr_player_misc_setting_9 1
execute if score #mr_spawn mr_player_misc_setting_9 matches 4.. run scoreboard players set #mr_spawn mr_player_misc_setting_9 0
function mr_b:mechanics/risk/contracts_changed
