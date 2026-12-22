# Cycles Risk Contract 10 once, then recalculates the shared Risk Score.
scoreboard players add #mr_spawn mr_player_misc_setting_10 1
execute if score #mr_spawn mr_player_misc_setting_10 matches 4.. run scoreboard players set #mr_spawn mr_player_misc_setting_10 0
function mr_b:mechanics/risk/contracts_changed
