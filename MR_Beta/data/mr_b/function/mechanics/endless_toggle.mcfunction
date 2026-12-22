# Lobby toggle for Endless Mode (cannot change once a run is starting or underway).
execute unless entity @e[name=player_spawn,limit=1,type=marker] run return fail
execute if data storage mr_b:main gamestate.wave_starting run return fail
execute if data storage mr_b:main gamestate.run_ongoing run return fail
execute if score #mr_spawn mr_endless_mode matches 1 run scoreboard players set #t mr_boss_tmp 0
execute unless score #mr_spawn mr_endless_mode matches 1 run scoreboard players set #t mr_boss_tmp 1
scoreboard players operation #mr_spawn mr_endless_mode = #t mr_boss_tmp
execute if score #mr_spawn mr_endless_mode matches 1 run title @a[team=rift_party] actionbar {text:"-- [Mode] Endless: ON --",bold:true,color:"gold"}
execute if score #mr_spawn mr_endless_mode matches 0 run title @a[team=rift_party] actionbar {text:"-- [Mode] Endless: OFF --",bold:true,color:"gray"}
