# Runs as a delayed-timer marker that carries mr_boss_id; runs fallen_fs_collision as the Fallen with that id.
scoreboard players operation #boss mr_boss_tmp = @s mr_boss_id
execute as @e[tag=fallen] if score @s mr_boss_id = #boss mr_boss_tmp at @s run function mr_b:boss/the_fallen/fallen_fs_collision
