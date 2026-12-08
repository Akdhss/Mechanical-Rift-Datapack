tag @s add mr_vape_withdrawal
attribute @s minecraft:movement_speed modifier remove mr_b:vape_speed
attribute @s minecraft:attack_damage modifier remove mr_b:vape_damage

# These remain until the player uses the Oxygen again.
attribute @s minecraft:movement_speed modifier add mr_b:vape_slow -0.07 add_value
attribute @s minecraft:attack_speed modifier add mr_b:vape_attack_speed -0.75 add_value
effect give @s wither 10 0 true



tellraw @s [{"text":" OXYGEN LOW!","color":"red","bold":true}]
playsound minecraft:entity.elder_guardian.curse master @s ~ ~ ~ 0.7 0.8
