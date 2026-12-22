execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
kill @e[name=west_spawn]
summon marker ~ ~.5 ~ {CustomName:"west_spawn",Tags:["spawnpoint"]}
say West spawn set!

execute at @e[name=west_spawn] run forceload add ~ ~