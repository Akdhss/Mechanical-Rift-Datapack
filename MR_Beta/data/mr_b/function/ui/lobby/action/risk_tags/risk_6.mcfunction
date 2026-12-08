# Cycles Risk Contract 6 once, then recalculates the shared Risk Score.
scoreboard players add @s mr_player_misc_setting_6 1
execute if score @s mr_player_misc_setting_6 matches 4.. run scoreboard players set @s mr_player_misc_setting_6 0
function mr_b:mechanics/risk/contracts_changed
