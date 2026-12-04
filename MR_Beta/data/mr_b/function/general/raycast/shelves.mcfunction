# !! UNVERIFIED SHAPE: back panel 3px thick + 4px top and bottom boards (5px deep in total).
# If F3+B shows a different outline, only edit the numbers below.
execute if score .pz global_ray matches 13..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=north] run return 1
execute if score .pz global_ray matches 11..12 if score .py global_ray matches 12..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=north] run return 1
execute if score .pz global_ray matches 11..12 if score .py global_ray matches 0..3 if block ~ ~ ~ #minecraft:wooden_shelves[facing=north] run return 1
execute if score .pz global_ray matches 0..2 if block ~ ~ ~ #minecraft:wooden_shelves[facing=south] run return 1
execute if score .pz global_ray matches 3..4 if score .py global_ray matches 12..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=south] run return 1
execute if score .pz global_ray matches 3..4 if score .py global_ray matches 0..3 if block ~ ~ ~ #minecraft:wooden_shelves[facing=south] run return 1
execute if score .px global_ray matches 13..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=west] run return 1
execute if score .px global_ray matches 11..12 if score .py global_ray matches 12..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=west] run return 1
execute if score .px global_ray matches 11..12 if score .py global_ray matches 0..3 if block ~ ~ ~ #minecraft:wooden_shelves[facing=west] run return 1
execute if score .px global_ray matches 0..2 if block ~ ~ ~ #minecraft:wooden_shelves[facing=east] run return 1
execute if score .px global_ray matches 3..4 if score .py global_ray matches 12..15 if block ~ ~ ~ #minecraft:wooden_shelves[facing=east] run return 1
execute if score .px global_ray matches 3..4 if score .py global_ray matches 0..3 if block ~ ~ ~ #minecraft:wooden_shelves[facing=east] run return 1
return 0
