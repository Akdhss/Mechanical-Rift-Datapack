# Remove the modifier's item and effects when disabled or when the run ends.
clear @s *[custom_data={mr_vape:1b}]
execute if entity @s[tag=mr_vape_withdrawal] run effect clear @s minecraft:slowness
execute if entity @s[tag=mr_vape_withdrawal] run effect clear @s minecraft:weakness
execute if entity @s[tag=mr_vape_withdrawal] run effect clear @s minecraft:mining_fatigue
tag @s remove mr_vape_active
tag @s remove mr_vape_withdrawal
scoreboard players reset @s mr_mod_vape_timer
attribute @s minecraft:movement_speed modifier remove mr_b:vape_speed
attribute @s minecraft:attack_damage modifier remove mr_b:vape_damage

attribute @s minecraft:movement_speed modifier remove mr_b:vape_slow
attribute @s minecraft:attack_speed modifier remove mr_b:vape_attack_speed