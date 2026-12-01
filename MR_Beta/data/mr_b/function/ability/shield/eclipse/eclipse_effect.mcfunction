tag @s add eclipse_effect_used
tag @r[tag=party_dead,tag=!second_wind,limit=2] add eclipse_effect
execute as @a[tag=eclipse_effect] unless score @s mr_enchant_lily_time matches 1.. run scoreboard players set @s mr_enchant_lily_time 1

execute if entity @a[tag=eclipse_effect] run scoreboard objectives modify mr_enchant_lily_time displayname "Respawn Timer"
execute if entity @a[tag=eclipse_effect] run scoreboard objectives setdisplay sidebar.team.green mr_enchant_lily_time

effect give @a[team=rift_party] speed 10 1 true
effect give @a[team=rift_party] absorption 10 2 true
effect give @a[team=rift_party] instant_health 2 2 true
execute as @a[team=rift_party] run function mr_b:effect/cleanse/cleanse_effect


tag @e[team=rift_enemy] add mr_stun
execute if score @s mr_effect_stun_time matches ..20 run scoreboard players set @e[team=rift_enemy] mr_effect_stun_time 20
execute as @a[tag=mr_stun] store result bossbar bind_effect max run scoreboard players get @s mr_effect_stun_time

tag @e[team=rift_enemy] add mr_bind
execute if score @s mr_effect_bind_time matches ..120 run scoreboard players set @e[team=rift_enemy] mr_effect_bind_time 120
execute as @a[tag=mr_bind] store result bossbar bind_effect max run scoreboard players get @s mr_effect_bind_time


