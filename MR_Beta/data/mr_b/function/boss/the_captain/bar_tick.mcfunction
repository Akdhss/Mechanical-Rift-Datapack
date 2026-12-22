# Runs every tick as the Captain part that can currently be damaged (it owns the bar).
execute store result storage mr_b:boss ctx.id int 1 run scoreboard players get @s mr_boss_id
function mr_b:boss/the_captain/bar_set with storage mr_b:boss ctx
