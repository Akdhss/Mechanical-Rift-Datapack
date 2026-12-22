execute unless entity @e[name=player_spawn,limit=1,type=marker] run return fail
execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
scoreboard players add #mr_spawn mr_wave_dlc 1
execute if score #mr_spawn mr_player_count matches 1 if score #mr_spawn mr_wave_dlc matches 2 run scoreboard players reset #mr_spawn mr_wave_dlc
execute if score #mr_spawn mr_wave_dlc matches 3.. run scoreboard players reset #mr_spawn mr_wave_dlc
execute as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/dlc_title