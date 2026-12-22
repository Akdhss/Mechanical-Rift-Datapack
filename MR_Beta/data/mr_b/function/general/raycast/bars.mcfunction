# Iron and copper bars: thin vertical center post plus connected arms.
# Bars are 2/16 thick and full height. The central post is always present.
execute if score .px global_ray matches 7..8 if score .pz global_ray matches 7..8 if block ~ ~ ~ #mr_b:raycast_bars run return 1

# North arm
execute if score .px global_ray matches 7..8 if score .pz global_ray matches ..6 if block ~ ~ ~ #mr_b:raycast_bars[north=true] run return 1
# South arm
execute if score .px global_ray matches 7..8 if score .pz global_ray matches 9..15 if block ~ ~ ~ #mr_b:raycast_bars[south=true] run return 1
# West arm
execute if score .pz global_ray matches 7..8 if score .px global_ray matches ..6 if block ~ ~ ~ #mr_b:raycast_bars[west=true] run return 1
# East arm
execute if score .pz global_ray matches 7..8 if score .px global_ray matches 9..15 if block ~ ~ ~ #mr_b:raycast_bars[east=true] run return 1
return 0
