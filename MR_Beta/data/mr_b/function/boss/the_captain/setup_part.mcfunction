# Runs as each new Captain part (mount and rider).
scoreboard players operation @s mr_boss_id = #slot mr_boss_tmp
enchant @s[type=pillager] quick_charge 3
enchant @s[type=pillager] unbreaking 3
effect give @s[tag=!captain_mount] speed infinite 1 true
effect give @s glowing infinite 0 true
execute if score #mr_spawn mr_difficulty matches 1 run attribute @s max_health modifier add boss_max_health 2 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 2 run attribute @s max_health modifier add boss_max_health 4 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 3 run attribute @s max_health modifier add boss_max_health 6 add_multiplied_total
execute if score #mr_spawn mr_difficulty matches 4 run attribute @s max_health modifier add boss_max_health 9 add_multiplied_total
execute if score #tierb mr_scale_tmp matches 1.. run function mr_b:boss/endless_hp with storage mr_b:scale calc
data modify entity @s Health set value 100000f
execute as @s[tag=!boss_invulnerable] run function mr_b:boss/boss_ult_thresh
