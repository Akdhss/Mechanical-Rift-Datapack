# Stairs. Mirror upside-down stairs so the same maths works, then: slab part, then the step part.
execute if block ~ ~ ~ #minecraft:stairs[half=top] run scoreboard players set .t global_ray 15
execute if block ~ ~ ~ #minecraft:stairs[half=top] run scoreboard players operation .t global_ray -= .py global_ray
execute if block ~ ~ ~ #minecraft:stairs[half=top] run scoreboard players operation .py global_ray = .t global_ray
# lower half is always solid (after mirroring)
execute if score .py global_ray matches ..7 run return 1
# upper half = the step. Which quarter is solid depends on facing + shape
execute if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=east,shape=straight] run return 1
execute if score .px global_ray matches 8.. if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=east,shape=outer_left] run return 1
execute if score .px global_ray matches 8.. if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=east,shape=outer_right] run return 1
execute if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=east,shape=inner_left] run return 1
execute if score .px global_ray matches ..7 if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=east,shape=inner_left] run return 1
execute if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=east,shape=inner_right] run return 1
execute if score .px global_ray matches ..7 if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=east,shape=inner_right] run return 1
execute if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=west,shape=straight] run return 1
execute if score .px global_ray matches ..7 if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=west,shape=outer_left] run return 1
execute if score .px global_ray matches ..7 if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=west,shape=outer_right] run return 1
execute if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=west,shape=inner_left] run return 1
execute if score .px global_ray matches 8.. if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=west,shape=inner_left] run return 1
execute if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=west,shape=inner_right] run return 1
execute if score .px global_ray matches 8.. if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=west,shape=inner_right] run return 1
execute if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=south,shape=straight] run return 1
execute if score .pz global_ray matches 8.. if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=south,shape=outer_left] run return 1
execute if score .pz global_ray matches 8.. if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=south,shape=outer_right] run return 1
execute if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=south,shape=inner_left] run return 1
execute if score .pz global_ray matches ..7 if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=south,shape=inner_left] run return 1
execute if score .pz global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=south,shape=inner_right] run return 1
execute if score .pz global_ray matches ..7 if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=south,shape=inner_right] run return 1
execute if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=north,shape=straight] run return 1
execute if score .pz global_ray matches ..7 if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=north,shape=outer_left] run return 1
execute if score .pz global_ray matches ..7 if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=north,shape=outer_right] run return 1
execute if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=north,shape=inner_left] run return 1
execute if score .pz global_ray matches 8.. if score .px global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=north,shape=inner_left] run return 1
execute if score .pz global_ray matches ..7 if block ~ ~ ~ #minecraft:stairs[facing=north,shape=inner_right] run return 1
execute if score .pz global_ray matches 8.. if score .px global_ray matches 8.. if block ~ ~ ~ #minecraft:stairs[facing=north,shape=inner_right] run return 1
return 0
