## Runs as the hit enemy, at the ray position.
item replace entity @s armor.body with stone_button[enchantments={"mr_b:enemy/death_check":1},equippable={slot:body}]
function mr_b:enemy_wave/enemy/death_effect/check
execute if entity @a[tag=raycast_tdf,tag=!tdf_trademark_spawned] run tag @s add trademark_death_spawn
execute as @a[tag=raycast_tdf,tag=!tdf_trademark_spawned,limit=1] run tag @s add tdf_trademark_spawned

execute if entity @s[tag=tdf_hit] run return fail
tag @s add tdf_hit

# final bullet: no body-part logic, it just deletes the target
execute if entity @a[tag=raycast_tdf,tag=tdf_final] run return run function mr_b:ability/crossbow/tour_de_force/raycast/collision/final

# Detect headshots / bodyshots / legshots (same geometry as Headhunter)
execute positioned ~ ~0.35 ~ unless entity @s[dx=0,tag=!raycast_tdf] positioned ~ ~-0.3 ~ run function mr_b:ability/crossbow/tour_de_force/raycast/collision/headshot
execute positioned ~ ~0.35 ~ if entity @s[dx=0,tag=!raycast_tdf] positioned ~ ~-2 ~ if entity @s[dx=0] run function mr_b:ability/crossbow/tour_de_force/raycast/collision/bodyshot
execute positioned ~ ~-1.95 ~ unless entity @s[dx=0,tag=!raycast_tdf] run function mr_b:ability/crossbow/tour_de_force/raycast/collision/legshot

particle crit ~ ~ ~ 0 0 0 0 5
