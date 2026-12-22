execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
kill @e[name=east_spawn]
summon marker ~ ~.5 ~ {CustomName:"east_spawn",Tags:["spawnpoint"],}
say East spawn set!

execute at @e[name=east_spawn] run forceload add ~ ~