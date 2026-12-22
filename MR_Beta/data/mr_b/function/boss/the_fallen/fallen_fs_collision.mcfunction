# Runs as the Fallen (via collision_dispatch), at the Fallen. Only this boss is touched.
tag @s add mr_src
execute if entity @s[tag=collapse_ready] as @e[team=rift_party,distance=..3] run damage @s 6 magic by @e[tag=mr_src,limit=1]
execute if entity @s[tag=!collapse_ready] as @e[team=rift_party,distance=..3] run damage @s 4 magic by @e[tag=mr_src,limit=1]
scoreboard players add @s mr_fallen_tp_range 1

particle mycelium ~ ~1 ~ 0.2 0.4 0.2 0 20
particle trial_spawner_detection_ominous ~ ~1 ~ 0.2 0.4 0.2 0 20

execute if score @s mr_fallen_tp_range matches ..10 run summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_fallen_collision","mr_timer_unset"]}
execute if score @s mr_fallen_tp_range matches ..10 run scoreboard players set @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] mr_timer 1
execute if score @s mr_fallen_tp_range matches ..10 run scoreboard players operation @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] mr_boss_id = @s mr_boss_id
execute if score @s mr_fallen_tp_range matches ..10 run tag @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] remove mr_timer_unset
execute if score @s mr_fallen_tp_range matches 11.. run scoreboard players reset @s mr_fallen_tp_range

execute if entity @s[tag=!collapse_ready,tag=fallen_juggle] if entity @e[team=rift_party,distance=..5] if score #mr_spawn mr_difficulty matches 2.. run function mr_b:boss/the_fallen/fallen_sl_effect
execute if entity @s[tag=!collapse_ready,tag=fallen_juggle] if entity @e[team=rift_party,distance=..5] if score #mr_spawn mr_difficulty matches 2.. run function mr_b:boss/the_fallen/sfx/skill_wind_up
execute if entity @s[tag=!collapse_ready,tag=fallen_juggle] if entity @e[team=rift_party,distance=..5] if score #mr_spawn mr_difficulty matches 2.. run tag @s remove fallen_juggle
tag @s remove mr_src
