execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail

kill @e[name=south_spawn]
summon marker ~ ~.5 ~ {CustomName:"south_spawn",Tags:["spawnpoint"]}
say South spawn set!
execute at @e[name=south_spawn] run forceload add ~ ~