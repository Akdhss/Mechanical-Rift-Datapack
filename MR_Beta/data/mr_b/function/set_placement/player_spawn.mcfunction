execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
kill @e[name=player_spawn]
summon marker ~ ~.5 ~ {CustomName:"player_spawn",Tags:["spawnpoint","newly_set_player_spawn","announce_event"]}

say Player spawn set!

execute at @e[name=player_spawn] run forceload add ~ ~