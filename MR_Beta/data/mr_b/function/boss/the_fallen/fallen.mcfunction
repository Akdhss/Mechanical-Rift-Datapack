# Spawns one Fallen in its own boss slot.
function mr_b:boss/slot_alloc
execute as @e[name=player_spawn,limit=1] at @s run summon wither_skeleton ~ ~20 ~ {PersistenceRequired:1b,CustomName:["The Fallen"],Tags:["spawning","fallen","collapse_ready","wave_mob","pathing_mob","boss","mr_unassigned_boss","mr_boss_new"],equipment:{mainhand:{id:iron_sword},head:{id:iron_helmet},chest:{id:iron_chestplate}}}
execute as @e[tag=mr_boss_new] run function mr_b:boss/the_fallen/setup
tag @e[tag=mr_boss_new] remove mr_boss_new
function mr_b:boss/the_fallen/bar_init with storage mr_b:boss ctx
