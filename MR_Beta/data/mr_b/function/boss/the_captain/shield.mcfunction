# Runs as the Captain rider: invulnerable while its mount lives.
execute store success score #alive mr_boss_tmp if function mr_b:boss/the_captain/mount_alive
execute if score #alive mr_boss_tmp matches 1 run data modify entity @s Invulnerable set value 1b
execute if score #alive mr_boss_tmp matches 1 run tag @s add boss_invulnerable
execute if score #alive mr_boss_tmp matches 0 run data modify entity @s Invulnerable set value 0b
execute if score #alive mr_boss_tmp matches 0 run tag @s remove boss_invulnerable
execute if score #alive mr_boss_tmp matches 0 store result score @s mr_captain_hp run data get entity @s Health
