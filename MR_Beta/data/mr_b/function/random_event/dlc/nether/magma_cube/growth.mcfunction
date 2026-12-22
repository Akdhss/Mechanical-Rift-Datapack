# Read current Magma Cube size
execute store result score @s mr_cube_size run data get entity @s Size 1

# Only increase the timer if size is below 4
execute if score @s mr_cube_size matches 0 run scoreboard players add @s mr_nether_magma_growth 1

# Check population when the growth timer reaches 10 seconds
execute if score @s mr_cube_size matches 0 if score @s mr_nether_magma_growth matches 2000.. run function mr_b:random_event/dlc/nether/magma_cube/count

# Allow growth only when fewer than 16 Magma Cubes exist
execute if score @s mr_cube_size matches 0 if score @s mr_nether_magma_growth matches 2000.. if score #magma_count mr_temp matches ..20 run tag @s add mr_nether_magma_grown

# Increase size
execute if entity @s[tag=mr_nether_magma_grown] if data entity @s {Size:0} run tag @s add mr_nether_magma_grow_success
execute if entity @s[tag=mr_nether_magma_grown] if data entity @s {Size:0} run data merge entity @s {Size:1}

# Reset timer after attempting growth
execute if score @s mr_nether_magma_growth matches 2000.. run scoreboard players set @s mr_nether_magma_growth 0

# Growth effects
execute if entity @s[tag=mr_nether_magma_grow_success] at @s run particle minecraft:flame ~ ~1 ~ .5 .5 .5 .03 18
execute if entity @s[tag=mr_nether_magma_grow_success] at @s as @a[team=rift_party,distance=..6,tag=party_alive] run function mr_b:enemy_wave/enemy/death_effect/magma_cube


tag @s remove mr_nether_magma_grown
tag @s remove mr_nether_magma_grow_success