execute as @e[tag=taunted_enemy] run attribute @s minecraft:follow_range base set 9999999999
tag @e remove taunted_enemy
tag @e remove taunted_source