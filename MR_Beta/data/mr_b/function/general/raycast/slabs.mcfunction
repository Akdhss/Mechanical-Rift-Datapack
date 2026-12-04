# type=bottom -> lower half solid, type=top -> upper half solid, type=double -> full block
execute if block ~ ~ ~ #minecraft:slabs[type=double] run return 1
execute if score .py global_ray matches ..7 if block ~ ~ ~ #minecraft:slabs[type=bottom] run return 1
execute if score .py global_ray matches 8.. if block ~ ~ ~ #minecraft:slabs[type=top] run return 1
return 0
