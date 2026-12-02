# Runs as the player every tick a bow is being drawn (advancement mr_b:bow_charge).
advancement revoke @s only mr_b:bow_charge

scoreboard players add @s mr_bow_ticks 1

# first tick of a draw: read the bow ONCE and cache which charged-shot enchant it has
execute if score @s mr_bow_ticks matches 1 run function mr_b:bow/charge/start

# every tick afterwards: only cheap scoreboard checks, no item/NBT reads
execute if score @s mr_bow_type matches 1.. run function mr_b:bow/charge/tick
