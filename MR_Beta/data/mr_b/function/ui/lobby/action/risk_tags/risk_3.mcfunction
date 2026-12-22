# Cycles Risk Contract 3 once, then recalculates the shared Risk Score.
scoreboard players add #mr_spawn mr_player_misc_setting_3 1
execute if score #mr_spawn mr_player_misc_setting_3 matches 3.. run scoreboard players set #mr_spawn mr_player_misc_setting_3 0
function mr_b:mechanics/risk/contracts_changed
