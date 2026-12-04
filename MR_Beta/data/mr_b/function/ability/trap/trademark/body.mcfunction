scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3

execute if entity @s[tag=armed_trap] as @e[tag=trap_body,tag=!trademark_anchor,predicate=mr_b:find/match_id] at @s run tp @s ~ ~ ~ ~10 ~