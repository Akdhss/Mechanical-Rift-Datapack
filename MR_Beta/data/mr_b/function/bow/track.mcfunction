# Runs every tick for players with mr_bow_ticks >= 1 (from mr_b:tick).
# If the draw counter did not move since last tick the player stopped drawing
# (released, cancelled, swapped item...) -> reset. This is the Dynamic Bows
# "charge_time == charge_time.last" check; it also fixes the old bug where a
# cancelled draw kept its charge for the next shot.
execute if score @s mr_bow_ticks = @s mr_bow_last run return run function mr_b:bow/reset
scoreboard players operation @s mr_bow_last = @s mr_bow_ticks
