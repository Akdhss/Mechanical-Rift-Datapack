# Cycles Risk Contract 1 once, then recalculates the shared Risk Score.
scoreboard players add #mr_spawn mr_player_misc_setting_1 1
execute if score #mr_spawn mr_player_misc_setting_1 matches 2.. run scoreboard players set #mr_spawn mr_player_misc_setting_1 0
function mr_b:mechanics/risk/contracts_changed
