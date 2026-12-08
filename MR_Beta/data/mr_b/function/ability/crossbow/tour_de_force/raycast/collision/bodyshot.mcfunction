tag @s add mr_shatter
execute if entity @e[name=player_spawn,scores={mr_difficulty=..3}] run damage @s 55 mr_b:blade_call by @a[tag=raycast_tdf,limit=1]
execute if entity @e[name=player_spawn,scores={mr_difficulty=4}] run damage @s 80 mr_b:blade_call by @a[tag=raycast_tdf,limit=1]
