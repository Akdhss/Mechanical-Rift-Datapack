tag @s add mr_shatter
execute as @e[name=player_spawn] if score #mr_spawn mr_difficulty matches ..3 as @e[tag=hh_hit] run damage @s 35 mr_b:blade_call by @a[tag=raycast_hh,limit=1]
execute as @e[name=player_spawn] if score #mr_spawn mr_difficulty matches 4 as @e[tag=hh_hit] run damage @s 50 mr_b:blade_call by @a[tag=raycast_hh,limit=1]

effect give @a[tag=raycast_hh] speed 5 0 true

execute if entity @p[tag=raycast_hh,tag=!headhunter_user] run return fail
execute unless score @p[tag=raycast_hh] mr_custom_weapon_headhunter_ammo matches 5 unless score @p[tag=raycast_hh] mr_custom_weapon_headhunter_ammo matches 1 run return fail

effect give @a[tag=raycast_hh] speed 5 2 true
#### Max out range to end the raycast