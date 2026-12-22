# warn-off-file execute-group
execute if data storage mr_b:main gamestate.run_fail_end run return fail

execute as @e[team=rift_enemy] run data merge entity @s {NoAI:1b,Silent:1b,Invulnerable:1b}
execute as @e[team=rift_enemy] run effect give @s glowing infinite 255 true

execute as @a[team=rift_party] at @s run playsound mr_b:system/run_fail

data modify storage mr_b:main gamestate.run_fail_end set value 1b
summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_run_fail","mr_timer_unset"]}
execute as @e[tag=mr_timer_run_fail,tag=mr_timer_unset] run scoreboard players set @s mr_timer 200
tag @e[tag=mr_timer_run_fail,tag=mr_timer_unset] remove mr_timer_unset


