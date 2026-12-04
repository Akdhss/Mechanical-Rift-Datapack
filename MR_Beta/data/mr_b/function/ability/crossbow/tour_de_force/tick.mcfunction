execute if score @s mr_tdf_shot_delay matches 1.. run scoreboard players remove @s mr_tdf_shot_delay 1
# weapon vanished (death, dropped into the void, sold): clean up
execute if score @s mr_tdf_ammo matches ..0 run return run function mr_b:ability/crossbow/tour_de_force/end
# not holding it: drop the zoom
execute unless items entity @s weapon.mainhand *[custom_data~{weapon:tour_de_force}] if score @s mr_tdf_scope matches 1.. run function mr_b:ability/crossbow/tour_de_force/scope/reset
execute if entity @s[tag=tdf_active] if items entity @s weapon.mainhand *[custom_data~{weapon:tour_de_force}] run title @s actionbar [{text:"[ ",color:"gray"},{score:{name:"@s",objective:"mr_tdf_ammo"},color:"gold"},{text:" / 4 ]",color:"gray"}]

execute if score @s mr_tdf_shot_delay matches ..0 if items entity @s weapon.mainhand *[custom_data~{weapon:tour_de_force}] run item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"minecraft:charged_projectiles":[{"id":"minecraft:arrow","count":1}]}}

