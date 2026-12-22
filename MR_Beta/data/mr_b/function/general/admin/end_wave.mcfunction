execute as @e[type=marker,name=player_spawn,limit=1] run function mr_b:objective/obj_clear

kill @e[tag=wave_mob]

scoreboard players set #mr_spawn mr_enemy_spawn 0

execute as @a[team=rift_party] run function mr_b:enemy_wave/end_wave

scoreboard players set #mr_spawn mr_wave_delay 1000
