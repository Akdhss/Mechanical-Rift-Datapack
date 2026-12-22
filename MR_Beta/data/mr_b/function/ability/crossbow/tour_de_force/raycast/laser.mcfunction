# warn-off-file execute-group
execute positioned ~ ~ ~ as @e[distance=..5,type=wither_skeleton,tag=boss,tag=dodge_ready,tag=!collapsing,tag=!silenced] at @s run tag @s add fallen_dodge

execute positioned ~ ~ ~ as @e[distance=..5,type=wither_skeleton,tag=boss,tag=dodge_ready,tag=!collapsing,tag=!silenced] at @s run function mr_b:boss/the_fallen/fallen_dodge_skill

execute as @e[type=!arrow,type=!armor_stand,type=!item_display,type=!marker,tag=!raycast_tdf,dx=0,team=rift_enemy] positioned ~-0.750 ~-0.750 ~-0.75 if entity @s[dx=0] positioned ~0.750 ~0.750 ~0.750 run function mr_b:ability/crossbow/tour_de_force/raycast/collision/collision


particle minecraft:firework ~ ~ ~ 0.05 0.05 0.05 0 1 force
particle dust_color_transition{from_color:[0.68,0.43,0.0],to_color:[1.0,0.77,0.28],scale:1} ~ ~ ~ 0.05 0.05 0.05 0 1 force
particle dust_color_transition{from_color:[0.64,0.0,0.68],to_color:[0.9,0.4,1.0],scale:1} ~ ~ ~ 0.05 0.05 0.05 0 1 force

execute if entity @s[tag=tdf_final] run particle electric_spark ~ ~ ~ 0 0 0 0 1 force

scoreboard players add .distance global_range 1

execute if score .distance global_range matches ..5200 positioned ^ ^ ^.25 rotated ~ ~ run function mr_b:ability/crossbow/tour_de_force/raycast/laser
