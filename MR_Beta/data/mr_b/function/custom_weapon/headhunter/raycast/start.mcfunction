execute if entity @s[tag=mr_stun] run return 0
execute if score @s mr_custom_weapon_headhunter_ammo matches ..0 run return 0
execute if score @s mr_custom_weapon_headhunter_shot_delay matches 1.. run return 0
scoreboard players reset @s mr_custom_weapon_headhunter_reload_time
scoreboard players set @s mr_custom_weapon_headhunter_shot_delay 5
tag @s add raycast_hh

item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"!minecraft:charged_projectiles":{}}}
#scoreboard players remove @s mr_custom_weapon_headhunter_ammo 1

execute store result score .random global_random run random value 1..3

execute if score .random global_random matches 1 run playsound mr_b:custom_weapon/headhunter/hh_shot_self master @s ~ ~ ~ 2 0.9
execute if score .random global_random matches 2 run playsound mr_b:custom_weapon/headhunter/hh_shot_self master @s ~ ~ ~ 2 1
execute if score .random global_random matches 3 run playsound mr_b:custom_weapon/headhunter/hh_shot_self master @s ~ ~ ~ 2 1.1

execute store result score .random global_random run random value 1..3

execute if score .random global_random matches 1 run playsound mr_b:custom_weapon/headhunter/hh_shot_ally master @a[tag=!raycast_hh,distance=..24] ~ ~ ~ 2 1
execute if score .random global_random matches 2 run playsound mr_b:custom_weapon/headhunter/hh_shot_ally2 master @a[tag=!raycast_hh,distance=..24] ~ ~ ~ 2 1
execute if score .random global_random matches 3 run playsound mr_b:custom_weapon/headhunter/hh_shot_ally3 master @a[tag=!raycast_hh,distance=..24] ~ ~ ~ 2 1

playsound mr_b:custom_weapon/headhunter/hh_shot_ally_far master @a[tag=!raycast_hh,distance=25..] ~ ~ ~ 2 1


execute as @a[tag=raycast_hh] anchored eyes positioned ^ ^ ^ run function mr_b:general/raycast/movement_error/headhunter



function mr_b:general/raycast/cleanup
tag @e[tag=hh_hit] remove hh_hit
tag @s remove raycast_hh

scoreboard players reset .distance global_range




scoreboard players remove @s mr_custom_weapon_headhunter_ammo 1

item replace entity @e[tag=trademark_death_spawn] armor.body with air
tag @e[tag=trademark_death_spawn] remove trademark_death_spawn


execute if entity @s[tag=!headhunter_user] run return fail
execute unless score @s mr_custom_weapon_headhunter_ammo matches 4 unless score @s mr_custom_weapon_headhunter_ammo matches 0 run return fail
playsound mr_b:custom_weapon/headhunter/hh_shot_self2 master @s ~ ~ ~ 2 1



