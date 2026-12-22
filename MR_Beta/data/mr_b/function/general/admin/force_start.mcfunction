scoreboard players set @a[team=rift_party] ready_state 1
function mr_b:mechanics/start_game

kill @e[tag=mr_timer_game_start]

execute as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/game_start