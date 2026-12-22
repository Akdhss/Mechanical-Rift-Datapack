execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
kill @e[name=lobby_spawn]
summon marker ~ ~.5 ~ {CustomName:"lobby_spawn",Tags:["spawnpoint"]}

say Lobby spawn set!
execute as @e[name=lobby_spawn] at @s run spawnpoint @a[team=rift_party] ~ ~ ~

execute at @e[name=lobby_spawn] run forceload add ~ ~