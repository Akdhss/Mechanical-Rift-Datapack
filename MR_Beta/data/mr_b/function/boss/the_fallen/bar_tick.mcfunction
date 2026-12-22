# Runs every tick as a Fallen.
execute store result storage mr_b:boss ctx.id int 1 run scoreboard players get @s mr_boss_id
function mr_b:boss/the_fallen/bar_set with storage mr_b:boss ctx
