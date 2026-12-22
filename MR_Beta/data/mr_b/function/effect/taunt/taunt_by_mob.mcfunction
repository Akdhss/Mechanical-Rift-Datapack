execute as @e[tag=taunted_enemy] run data remove entity @s last_hurt_by_player
execute as @e[tag=taunted_enemy] run data modify entity @s last_hurt_by_mob set from entity @n[tag=taunted_source] UUID
execute as @e[tag=taunted_enemy] run data modify entity @s ticks_since_last_hurt_by_mob set value 0

execute as @e[tag=taunted_enemy] run attribute @s minecraft:follow_range base set 0
effect give @a invisibility 1 0 true

summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_taunt_finish","mr_timer_unset"]}
execute as @e[tag=mr_timer_taunt_finish,tag=mr_timer_unset] run scoreboard players set @s mr_timer 1
tag @e[tag=mr_timer_taunt_finish,tag=mr_timer_unset] remove mr_timer_unset