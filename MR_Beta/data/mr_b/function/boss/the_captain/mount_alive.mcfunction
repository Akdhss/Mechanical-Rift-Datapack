# Runs as a Captain part: succeeds while its own mount (same boss slot) is still alive.
scoreboard players operation #boss mr_boss_tmp = @s mr_boss_id
execute as @e[tag=captain_mount] if score @s mr_boss_id = #boss mr_boss_tmp run return 1
return fail
