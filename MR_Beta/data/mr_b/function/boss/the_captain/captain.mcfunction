# Spawns one Captain (ravager mount + pillager rider) in its own boss slot.
function mr_b:boss/slot_alloc
execute as @e[name=player_spawn,limit=1] at @s run summon ravager ~ ~20 ~ {PersistenceRequired:1b,Tags:["captain","captain_mount","reinforcement_ready","wave_mob","pathing_mob","boss","mr_unassigned_boss","mr_boss_new"],Passengers:[{id:pillager,CustomName:"Captain",Tags:["captain","captain_rider","boss_invulnerable","wave_mob","boss","mr_boss_new"],Invulnerable:1b,equipment:{mainhand:{id:crossbow},head:{id:white_banner,tag:{BlockEntityTag:{Patterns:[{Color:15,Pattern:"mr"},{Color:8,Pattern:"bs"},{Color:7,Pattern:"cs"},{Color:8,Pattern:"bo"},{Color:15,Pattern:"ms"},{Color:8,Pattern:"hh"},{Color:8,Pattern:"mc"},{Color:15,Pattern:"bo"}]}}}}}]}
execute as @e[tag=mr_boss_new] run function mr_b:boss/the_captain/setup_part
execute as @e[tag=mr_boss_new,type=ravager] run function mr_b:boss/the_captain/setup_mount
tag @e[tag=mr_boss_new] remove mr_boss_new
function mr_b:boss/the_captain/bar_init with storage mr_b:boss ctx
