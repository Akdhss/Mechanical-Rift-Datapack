# warn-off-file target-selector-no-type
scoreboard players reset .blessing mr_ability_sanc_count

execute at @a[team=rift_party] run function mr_b:sfx/sanc_fall
summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_sanc_effect","mr_timer_unset"]}
execute as @e[tag=mr_timer_sanc_effect,tag=mr_timer_unset] run scoreboard players set @s mr_timer 20
tag @e[tag=mr_timer_sanc_effect,tag=mr_timer_unset] remove mr_timer_unset
tag @s remove sanc_finish
execute as @e[tag=sanc_blessing_target,distance=0..] at @s run summon marker ~ ~35 ~ {CustomName:"sanc_obelisk",Invisible:0b,Invulnerable:1b}
execute as @e[tag=sanc_blessing_target,distance=0..] at @s run summon marker ~ ~ ~ {CustomName:"sanc_obelisk_landing",Invisible:0b,Invulnerable:1b}
tag @e[tag=sanc_blessing_target,distance=0..] remove sanc_blessing_target

