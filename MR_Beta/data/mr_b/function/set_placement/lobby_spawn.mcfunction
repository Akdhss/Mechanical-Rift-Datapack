execute if entity @e[name=player_spawn,limit=1,type=marker,tag=wave_starting] run return fail
execute if entity @e[name=player_spawn,limit=1,type=marker,tag=run_ongoing] run return fail
kill @e[name=lobby_spawn]
summon marker ~ ~.5 ~ {CustomName:"lobby_spawn",Tags:["spawnpoint"]}

say Lobby spawn set!
execute as @e[name=lobby_spawn] at @s run spawnpoint @a[team=rift_party] ~ ~ ~
