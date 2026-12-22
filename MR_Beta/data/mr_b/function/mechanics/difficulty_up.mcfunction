execute unless entity @s run return fail
execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
execute if score #mr_spawn mr_difficulty matches 4.. run scoreboard players reset #mr_spawn mr_difficulty

scoreboard players add #mr_spawn mr_difficulty 1
function mr_b:mechanics/diff_title