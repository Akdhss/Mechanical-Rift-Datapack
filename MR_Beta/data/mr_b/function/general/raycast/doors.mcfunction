# Doors are 3/16 thick. Closed: on the back side of 'facing'. Open: on the hinge side.
execute if score .px global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=east,open=false] run return 1
execute if score .pz global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=east,open=true,hinge=right] run return 1
execute if score .pz global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=east,open=true,hinge=left] run return 1
execute if score .pz global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=south,open=false] run return 1
execute if score .px global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=south,open=true,hinge=right] run return 1
execute if score .px global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=south,open=true,hinge=left] run return 1
execute if score .px global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=west,open=false] run return 1
execute if score .pz global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=west,open=true,hinge=right] run return 1
execute if score .pz global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=west,open=true,hinge=left] run return 1
execute if score .pz global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=north,open=false] run return 1
execute if score .px global_ray matches 13.. if block ~ ~ ~ #minecraft:doors[facing=north,open=true,hinge=right] run return 1
execute if score .px global_ray matches ..2 if block ~ ~ ~ #minecraft:doors[facing=north,open=true,hinge=left] run return 1
return 0
