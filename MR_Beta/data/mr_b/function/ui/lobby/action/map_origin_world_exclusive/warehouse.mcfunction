say map selected [warehouse]

forceload remove all
scoreboard players reset @s mr_player_map_menu_toggle
function mr_b:set_placement/spawn_reset
execute positioned 178 69 428 run function mr_b:set_placement/lobby_spawn
execute positioned 64 57 443 run function mr_b:set_placement/east_spawn
execute positioned 121 58 468 run function mr_b:set_placement/north_spawn
execute positioned 185 54 425 run function mr_b:set_placement/south_spawn
execute positioned 116 66 428 run function mr_b:set_placement/west_spawn
execute positioned 135.5 54 426 run function mr_b:set_placement/player_spawn
tp @s 178 69 428
spawnpoint @a[team=rift_party] 178 69 428
scoreboard players reset @s mr_player_map_menu_toggle
