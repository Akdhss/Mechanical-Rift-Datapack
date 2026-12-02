# Wool jump / speed pads. Runs as + at every entity that is not in #mr_b:no_pad
# (items, markers, displays, projectiles... can't receive effects anyway).
# Same order as the old three global scans, now one scan with a far smaller candidate set.
execute if block ~ ~-1 ~ purple_wool run effect give @s jump_boost 1 3 true
execute if block ~ ~-1 ~ light_blue_wool run effect give @s speed 1 3 true
execute if block ~ ~-1.1 ~ purple_wool run effect clear @s jump_boost
