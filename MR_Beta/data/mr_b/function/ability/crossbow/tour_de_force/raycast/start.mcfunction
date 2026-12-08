execute if entity @s[tag=mr_stun] run return 0
execute unless score @s mr_tdf_ammo matches 1.. run return 0
execute if score @s mr_tdf_shot_delay matches 1.. run return 0
scoreboard players set @s mr_tdf_shot_delay 20
tag @s add raycast_tdf
tag @s remove tdf_trademark_spawned
# the 4th (last) bullet
execute if score @s mr_tdf_ammo matches 1 run tag @s add tdf_final
scoreboard players set @s mr_tdf_kill_check 0

item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"!minecraft:charged_projectiles":{}}}


# normal bullets stop at walls; the final bullet does not
execute as @a[tag=raycast_tdf] anchored eyes positioned ^ ^ ^ run function mr_b:ability/crossbow/tour_de_force/raycast/laser

tag @e[tag=tdf_hit] remove tdf_hit
scoreboard players reset .distance global_range

scoreboard players remove @s mr_tdf_ammo 1

item replace entity @e[tag=trademark_death_spawn] armor.body with air
tag @e[tag=trademark_death_spawn] remove trademark_death_spawn


# resolve the final bullet: kill = reload + buffs, miss = ultimate ends
execute if entity @s[tag=tdf_final] if score @s mr_tdf_kill_check matches 1.. run function mr_b:ability/crossbow/tour_de_force/kill_reward
execute if entity @s[tag=tdf_final] unless score @s mr_tdf_kill_check matches 1.. run function mr_b:ability/crossbow/tour_de_force/end


playsound mr_b:skill/tour_de_force/tdf_self_shoot_reload master @s ~ ~ ~ 2 1

playsound mr_b:skill/tour_de_force/tdf_ally_shoot master @a[tag=!raycast_tdf,distance=..24] ~ ~ ~ 2 1
playsound mr_b:skill/tour_de_force/tdf_ally_shoot_far master @a[tag=!raycast_tdf,distance=25..] ~ ~ ~ 2 1

tag @s remove tdf_final
tag @s remove raycast_tdf
tag @s remove tdf_trademark_spawned






