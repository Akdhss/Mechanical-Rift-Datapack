# Applies the selected Enemy Fortification tier once to each newly spawned enemy.
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_9 matches 1 run attribute @s minecraft:max_health modifier add mr_b:risk_fortification 0.25 add_multiplied_base
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_9 matches 2 run attribute @s minecraft:max_health modifier add mr_b:risk_fortification 0.5 add_multiplied_base
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_9 matches 3 run attribute @s minecraft:max_health modifier add mr_b:risk_fortification 0.75 add_multiplied_base
tag @s add mr_risk_fortified
