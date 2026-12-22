tag @s add mr_shatter
execute as @e[name=player_spawn] if score #mr_spawn mr_difficulty matches ..3 as @e[tag=tdf_hit] run damage @s 250 mr_b:blade_call by @a[tag=raycast_tdf,limit=1]
execute as @e[name=player_spawn] if score #mr_spawn mr_difficulty matches 4 as @e[tag=tdf_hit] run damage @s 999 mr_b:blade_call by @a[tag=raycast_tdf,limit=1]

