# Regular countdown timer dispatcher. Runs once per game tick.
scoreboard players remove @e[tag=mr_delayed_timer] mr_timer 1

execute as @e[tag=mr_timer_sanc_wind,scores={mr_timer=..0}] at @s run function mr_b:ability/sword/sanctuary/sanc_wind
kill @e[tag=mr_timer_sanc_wind,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_sanc_effect,scores={mr_timer=..0}] at @s run function mr_b:ability/sword/sanctuary/sanc_effect
kill @e[tag=mr_timer_sanc_effect,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_fallen_lines,scores={mr_timer=..0}] at @s run function mr_b:boss/the_fallen/lines_dispatch
kill @e[tag=mr_timer_fallen_lines,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_fallen_collision,scores={mr_timer=..0}] at @s run function mr_b:boss/the_fallen/collision_dispatch
kill @e[tag=mr_timer_fallen_collision,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_fallen_redirect,scores={mr_timer=..0}] at @s run function mr_b:boss/the_fallen/lines_dispatch
kill @e[tag=mr_timer_fallen_redirect,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_taunt_finish,scores={mr_timer=..0}] at @s run function mr_b:effect/taunt/finish
kill @e[tag=mr_timer_taunt_finish,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_run_fail,scores={mr_timer=..0}] at @s run function mr_b:mechanics/run_fail/fail_start
kill @e[tag=mr_timer_run_fail,scores={mr_timer=..0}]

execute as @e[tag=mr_timer_game_start,scores={mr_timer=..0}] at @s as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/game_start
kill @e[tag=mr_timer_game_start,scores={mr_timer=..0}]

# Remove any timer marker whose countdown was cleared or corrupted.
kill @e[tag=mr_delayed_timer,scores={mr_timer=..-1}]
