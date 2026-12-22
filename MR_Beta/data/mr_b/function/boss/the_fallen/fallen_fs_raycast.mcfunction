execute on target if entity @s[team=rift_party] unless entity @a[tag=fs_target] run tag @s add fs_target
execute at @s run tp @s ~ ~ ~ facing entity @n[tag=fs_target] eyes
execute at @s if score @s mr_fallen_skill_wind matches 20.. run tp @s ~ ~.2 ~

execute at @s if score @s mr_fallen_skill_wind matches 20.. run item replace entity @s saddle with saddle[enchantments={"mr_b:impulse/general_forward_impulse":10},equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty"}]
tag @s remove fallen_wind
effect clear @s slowness
tag @e remove fs_target
scoreboard players reset @s mr_fallen_skill_wind
scoreboard players add @s[tag=!collapse_ready] mr_fallen_dodge_cd 60
effect give @s minecraft:instant_damage 1 1 true
tag @s[tag=!collapse_ready] add fallen_juggle

summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_fallen_collision","mr_timer_unset"]}
execute as @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] run scoreboard players set @s mr_timer 1
scoreboard players operation @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] mr_boss_id = @s mr_boss_id
tag @e[tag=mr_timer_fallen_collision,tag=mr_timer_unset] remove mr_timer_unset



