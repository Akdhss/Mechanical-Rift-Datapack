execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
kill @e[name=north_spawn]
summon marker ~ ~.5 ~ {CustomName:"north_spawn",Tags:["spawnpoint"]}
say North spawn set!

execute at @e[name=north_spawn] run forceload add ~ ~