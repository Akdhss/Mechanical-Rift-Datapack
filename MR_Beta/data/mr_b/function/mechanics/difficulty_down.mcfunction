execute unless entity @s run return fail
execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
execute if score #mr_spawn mr_difficulty matches ..1 run tellraw @a[team=rift_party] {text:"--  Difficulty cannot be lowered further! --",bold:true,color:"gold"}
execute if score #mr_spawn mr_difficulty matches ..1 run return fail
scoreboard players reset #mr_spawn mr_wave_dlc
scoreboard players remove #mr_spawn mr_difficulty 1
tellraw @a[team=rift_party] {text:"-- Lowering Difficulty!  --",bold:true,color:"green"}
function mr_b:mechanics/diff_title