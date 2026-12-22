# warn-off-file execute-group

say map selected [trench]
forceload remove all
scoreboard players reset @s mr_player_map_menu_toggle
function mr_b:set_placement/spawn_reset

execute positioned -247.7 53 -125 run function mr_b:set_placement/player_spawn
execute positioned -247.7 53 -125 run function mr_b:set_placement/lobby_spawn
execute positioned -284.81 56.00 -241.04 run function mr_b:set_placement/east_spawn
execute positioned -258.52 57.00 -241.62 run function mr_b:set_placement/north_spawn
execute positioned -233.20 57.00 -242.54 run function mr_b:set_placement/south_spawn
execute positioned -206.49 57.00 -243.14 run function mr_b:set_placement/west_spawn

tp @s -247.7 53 -125
spawnpoint @a[team=rift_party] -247 53 -125
scoreboard players reset @s mr_player_map_menu_toggle
