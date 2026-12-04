execute positioned ~ ~ ~ as @e[distance=..5,type=wither_skeleton,tag=boss,tag=dodge_ready,tag=!collapsing,tag=!silenced] at @s run tag @s add fallen_dodge

execute positioned ~ ~ ~ as @e[distance=..5,type=wither_skeleton,tag=boss,tag=dodge_ready,tag=!collapsing,tag=!silenced] at @s run function mr_b:boss/the_fallen/fallen_dodge_skill

execute as @e[type=!arrow,type=!armor_stand,type=!item_display,type=!marker,tag=!raycast_hh,dx=0,team=rift_enemy] positioned ~-0.50 ~-0.50 ~-0.5 if entity @s[dx=0] positioned ~0.50 ~0.50 ~0.50 run function mr_b:custom_weapon/headhunter/raycast/collision/collision



particle dust{color:[0.95,0.65,0.31],scale:.5} ~ ~ ~ 0.05 0.05 0.05 0 1 force



scoreboard players add .distance global_range 1

# step checks the next point AND the mid-point; slabs/stairs/doors/walls/shelves only block where they are actually solid
execute if score .distance global_range matches ..1200 if function mr_b:general/raycast/step positioned ^ ^ ^.25 run function mr_b:custom_weapon/headhunter/raycast/laser


execute if entity @s[tag=raycast_hh,tag=!headhunter_user] run return fail
execute unless score @s mr_custom_weapon_headhunter_ammo matches 5 unless score @s mr_custom_weapon_headhunter_ammo matches 1 run return fail

particle electric_spark ^ ^ ^ 0 0 0 0 1 force

