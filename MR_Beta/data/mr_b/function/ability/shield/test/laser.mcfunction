# Raycast in 0.25-block steps, stopping at the first non-air block.
execute unless block ~ ~ ~ air as @e[tag=wave_mob] at @s run function mr_b:ability/shield/test/collision
scoreboard players add .distance global_range 1
execute if score .distance global_range matches ..500 positioned ^ ^ ^.25 rotated ~ ~ run function mr_b:ability/shield/test/laser
