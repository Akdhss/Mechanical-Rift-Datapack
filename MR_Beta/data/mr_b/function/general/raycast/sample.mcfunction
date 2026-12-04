# Reads WHERE inside its block the current execution position is.
# Result: .px .py .pz (global_ray) = position inside the block in sixteenths (0..15)
# Uses one marker (fixed UUID) that is moved to the ray point so its Pos can be read.
execute unless entity 000004be-0000-04be-0000-04be000004be run summon marker ~ ~ ~ {UUID:[I;1214,1214,1214,1214]}
tp 000004be-0000-04be-0000-04be000004be ~ ~ ~
execute store result score .px global_ray run data get entity 000004be-0000-04be-0000-04be000004be Pos[0] 16
execute store result score .py global_ray run data get entity 000004be-0000-04be-0000-04be000004be Pos[1] 16
execute store result score .pz global_ray run data get entity 000004be-0000-04be-0000-04be000004be Pos[2] 16
scoreboard players operation .px global_ray %= .16 global_ray
scoreboard players operation .py global_ray %= .16 global_ray
scoreboard players operation .pz global_ray %= .16 global_ray
