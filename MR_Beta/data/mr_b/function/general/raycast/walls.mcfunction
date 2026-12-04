# Wall: post is 8x8 (4..11). Arms are 6 wide (5..10); 'low' arms are 14/16 high, 'tall' arms are full height.
execute if score .px global_ray matches 4..11 if score .pz global_ray matches 4..11 if block ~ ~ ~ #minecraft:walls[up=true] run return 1
execute if score .px global_ray matches 5..10 if score .pz global_ray matches 0..10 if block ~ ~ ~ #minecraft:walls[north=tall] run return 1
execute if score .py global_ray matches 0..13 if score .px global_ray matches 5..10 if score .pz global_ray matches 0..10 if block ~ ~ ~ #minecraft:walls[north=low] run return 1
execute if score .px global_ray matches 5..10 if score .pz global_ray matches 5..15 if block ~ ~ ~ #minecraft:walls[south=tall] run return 1
execute if score .py global_ray matches 0..13 if score .px global_ray matches 5..10 if score .pz global_ray matches 5..15 if block ~ ~ ~ #minecraft:walls[south=low] run return 1
execute if score .px global_ray matches 5..15 if score .pz global_ray matches 5..10 if block ~ ~ ~ #minecraft:walls[east=tall] run return 1
execute if score .py global_ray matches 0..13 if score .px global_ray matches 5..15 if score .pz global_ray matches 5..10 if block ~ ~ ~ #minecraft:walls[east=low] run return 1
execute if score .px global_ray matches 0..10 if score .pz global_ray matches 5..10 if block ~ ~ ~ #minecraft:walls[west=tall] run return 1
execute if score .py global_ray matches 0..13 if score .px global_ray matches 0..10 if score .pz global_ray matches 5..10 if block ~ ~ ~ #minecraft:walls[west=low] run return 1
return 0
