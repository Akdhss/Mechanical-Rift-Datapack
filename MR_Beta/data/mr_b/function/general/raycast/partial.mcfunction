# Is the current ray position INSIDE the solid part of a partial block (slab/stair/door/wall/shelf)?
# Run at the ray position. Returns 1 = solid (ray is blocked), 0 = empty space (ray passes).
function mr_b:general/raycast/sample
execute if block ~ ~ ~ #minecraft:slabs run return run function mr_b:general/raycast/slabs
execute if block ~ ~ ~ #minecraft:stairs run return run function mr_b:general/raycast/stairs
execute if block ~ ~ ~ #minecraft:doors run return run function mr_b:general/raycast/doors
execute if block ~ ~ ~ #minecraft:walls run return run function mr_b:general/raycast/walls
execute if block ~ ~ ~ #minecraft:wooden_shelves run return run function mr_b:general/raycast/shelves
execute if block ~ ~ ~ #mr_b:raycast_bars run return run function mr_b:general/raycast/bars
return 0
