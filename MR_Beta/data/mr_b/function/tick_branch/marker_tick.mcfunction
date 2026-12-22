# warn-off-file target-selector-no-type
# warn-off-file execute-group
execute at @s run tp @s ~ ~ ~ ~10 ~

# Risk Contract initialization and score calculation.
execute unless score #mr_spawn mr_player_misc_setting_1 matches 0..1 run scoreboard players set #mr_spawn mr_player_misc_setting_1 0
execute unless score #mr_spawn mr_player_misc_setting_2 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_2 0
execute unless score #mr_spawn mr_player_misc_setting_3 matches 0..2 run scoreboard players set #mr_spawn mr_player_misc_setting_3 0
execute unless score #mr_spawn mr_player_misc_setting_4 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_4 0
execute unless score #mr_spawn mr_player_misc_setting_5 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_5 0
execute unless score #mr_spawn mr_player_misc_setting_6 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_6 0
execute unless score #mr_spawn mr_player_misc_setting_7 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_7 0
execute unless score #mr_spawn mr_player_misc_setting_8 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_8 0
execute unless score #mr_spawn mr_player_misc_setting_9 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_9 0
execute unless score #mr_spawn mr_player_misc_setting_10 matches 0..3 run scoreboard players set #mr_spawn mr_player_misc_setting_10 0
function mr_b:mechanics/risk/recalculate


tag @s remove newly_set_player_spawn

# Count every living wave mob; an entity-existence check only returns 0 or 1.
scoreboard players set #mr_spawn mr_enemy_count 0
execute as @e[tag=wave_mob] run scoreboard players add #mr_spawn mr_enemy_count 1
scoreboard players operation @s mr_enemy_count = #mr_spawn mr_enemy_count
execute store result score #mr_spawn mr_player_count if entity @a[team=rift_party]
bossbar set wave_progress name [{"text":"Enemies Left: ","bold":true,"color":"dark_red"},{"score":{"name":"@s","objective":"mr_enemy_count"}}]


execute store result bossbar wave_delay value run scoreboard players get #mr_spawn mr_wave_delay

execute store result storage mr_b:timer current_ticks float 1.0 run scoreboard players get #mr_spawn mr_wave_delay
execute store result score @s mr_wave_delay_display run compute entity @s float mr_b:second_convert
bossbar set wave_delay name [{"text":"Time until next wave: ","bold":true,"color":"#00DB9A"},{"score":{"name":"@s","objective":"mr_wave_delay_display"}},{"text":"s","bold":true,"color":"#00DB9A"}]



execute if data storage mr_b:main gamestate.run_ongoing run scoreboard players add #mr_spawn mr_enemy_aggro_time 1
execute unless score @s mr_enemy_count matches 1.. run scoreboard players reset #mr_spawn mr_enemy_aggro_time
execute if score #mr_spawn mr_enemy_aggro_time matches 250.. as @e[team=rift_enemy] run data modify entity @s last_hurt_by_mob set from entity @e[team=rift_party,limit=1,sort=random] UUID
execute if score #mr_spawn mr_enemy_aggro_time matches 250.. run scoreboard players reset #mr_spawn mr_enemy_aggro_time





#enemy spawn start
execute if data storage mr_b:main gamestate.run_ongoing if score #mr_spawn mr_enemy_spawn matches 1.. if score @s mr_enemy_count matches ..59 at @s run function mr_b:enemy_wave/enemy_spawn


#endless spawn
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=endless_enabled] if score #mr_spawn mr_wave <= #mr_spawn mr_wave_cap if score @s mr_enemy_count matches 1.. run scoreboard players add #mr_spawn mr_enemy_endless_time 1
# Fixed interval for all Endless Onslaught tiers; tiers change batch size only.
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=endless_enabled] if score #mr_spawn mr_player_misc_setting_2 matches 1..3 if score #mr_spawn mr_enemy_endless_time matches 1500.. run function mr_b:enemy_wave/endless_spawn
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=endless_enabled] if score #mr_spawn mr_enemy_endless_time matches 1500.. run scoreboard players reset #mr_spawn mr_enemy_endless_time



execute unless score @s[tag=!obj_storm] mr_enemy_count matches 1.. if score #mr_spawn mr_wave_delay matches 1.. at @s run bossbar set wave_delay players @a[team=rift_party]
execute if score @s mr_enemy_count matches 1.. if score #mr_spawn mr_wave_delay matches 1.. at @s run bossbar set wave_delay players @a[tag=test]


execute if score @s mr_enemy_count matches 1..10 unless score #mr_spawn mr_enemy_spawn matches 1.. run scoreboard players add #mr_spawn mr_enemy_late_ping 1
execute if score @s mr_enemy_count matches 11.. run scoreboard players reset #mr_spawn mr_enemy_late_ping
execute if data storage mr_b:main gamestate.run_ongoing if score #mr_spawn mr_enemy_spawn matches 1.. run data remove storage mr_b:main gamestate.wave_finished
execute if data storage mr_b:main gamestate.run_ongoing if score #mr_spawn mr_enemy_spawn matches 1.. run data remove storage mr_b:main gamestate.wave_starting
execute if score #mr_spawn mr_enemy_late_ping matches 150.. if score @s mr_enemy_count matches 1..10 run function mr_b:mechanics/enemy_ping


execute if score #mr_spawn mr_wave_delay matches 20 as @n[limit=999,team=rift_party] at @s run function mr_b:sfx/start_ding
execute if score #mr_spawn mr_wave_delay matches 40 as @n[limit=999,team=rift_party] at @s run function mr_b:sfx/start_ding
execute if score #mr_spawn mr_wave_delay matches 60 as @n[limit=999,team=rift_party] at @s run function mr_b:sfx/start_ding

execute if data storage mr_b:main gamestate.pregame_prep unless data storage mr_b:main gamestate.run_ongoing if data storage mr_b:main gamestate.wave_starting if score #mr_spawn mr_wave_delay matches 1.. run function mr_b:mechanics/prep_vote/tick


# Wave timers only run during an active run or the pre-game preparation phase.
# Selecting a map in the lobby must not create or tick a countdown.
execute if data storage mr_b:main gamestate.run_ongoing if score @s[tag=!objective_active_force] mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 0 run scoreboard players set #mr_spawn mr_wave_delay 1000
execute if data storage mr_b:main gamestate.run_ongoing if score @s[tag=!objective_active_force] mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 1.. run scoreboard players remove #mr_spawn mr_wave_delay 1
execute if data storage mr_b:main gamestate.pregame_prep if data storage mr_b:main gamestate.wave_starting if score @s[tag=!objective_active_force] mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 1.. run scoreboard players remove #mr_spawn mr_wave_delay 1
execute if data storage mr_b:main gamestate.run_ongoing if score #mr_spawn mr_wave <= #mr_spawn mr_wave_cap if score @s mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 0 run function mr_b:enemy_wave/new_wave
execute if data storage mr_b:main gamestate.pregame_prep if data storage mr_b:main gamestate.wave_starting unless data storage mr_b:main gamestate.run_ongoing if score @s mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 0 as @a[team=rift_party,tag=!item_set_bought] run function mr_b:mechanics/player/default_freemix
execute if data storage mr_b:main gamestate.pregame_prep if data storage mr_b:main gamestate.wave_starting unless data storage mr_b:main gamestate.run_ongoing if score @s mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 0 run function mr_b:enemy_wave/wave_start


execute if data storage mr_b:main gamestate.run_ongoing if entity @a[tag=party_dead,tag=!determination_active] unless entity @a[tag=party_alive] run function mr_b:mechanics/run_fail


execute unless score #mr_spawn mr_enemy_spawn matches 1.. unless data storage mr_b:main gamestate.wave_finished unless data storage mr_b:main gamestate.wave_starting if entity @s[tag=!objective_active_force] if score @s mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 1.. run scoreboard players add #mr_spawn mr_wave_count 1

execute unless score #mr_spawn mr_enemy_spawn matches 1.. unless data storage mr_b:main gamestate.wave_finished unless data storage mr_b:main gamestate.wave_starting if entity @s[tag=!objective_active_force] if score @s mr_enemy_count matches 0 if score #mr_spawn mr_wave_delay matches 1.. as @a[team=rift_party] run function mr_b:enemy_wave/end_wave


execute if data storage mr_b:main gamestate.wave_starting as @a[team=rift_party] if score @s player_death matches 1.. run function mr_b:mechanics/dead_respawn

execute unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting store result score #mr_spawn mr_team_current if entity @a[team=rift_party,scores={ready_state=1}]
execute unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting store result score #mr_spawn mr_team_max if entity @a[team=rift_party]

execute unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting store result bossbar team_status value run scoreboard players get #mr_spawn mr_team_current
execute unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting store result bossbar team_status max run scoreboard players get #mr_spawn mr_team_max


execute if score #mr_spawn mr_team_current < #mr_spawn mr_team_max run bossbar set team_status name [{"text":" Team Status [ ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_current"},"color":"red"},{"text":" / ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_max"},"color":"dark_green"},{"text":" ]","bold":true,"color":"dark_green"}]

execute if score #mr_spawn mr_team_current = #mr_spawn mr_team_max run bossbar set team_status name [{"text":" Team Status [ ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_current"},"color":"green"},{"text":" / ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_max"},"color":"dark_green"},{"text":" ]","bold":true,"color":"dark_green"}]

bossbar set team_status players @a[team=rift_party,tag=!party_alive,tag=!party_dead]



execute if score #mr_spawn mr_wave_delay matches 999 run function mr_b:boss/boss_gate



execute if data storage mr_b:main gamestate.run_ongoing store result bossbar wave_progress value run scoreboard players get @s mr_enemy_count


# Event roll interval comes from mr_event_threshold (data driven, shrinks every 5th wave).
execute if score #mr_spawn mr_wave <= #mr_spawn mr_wave_cap if data storage mr_b:main gamestate.run_ongoing if score @s mr_enemy_count matches 1.. run scoreboard players add #mr_spawn mr_event_time 1
execute if entity @s[tag=!event_guaranteed] if score #mr_spawn mr_event_time >= #mr_spawn mr_event_threshold store result score #mr_spawn mr_event_chance run random value 1..2
execute if entity @s[tag=event_guaranteed] if score #mr_spawn mr_event_time >= #mr_spawn mr_event_threshold store result score #mr_spawn mr_event_chance run random value 2..3
execute if score #mr_spawn mr_event_time >= #mr_spawn mr_event_threshold run scoreboard players reset #mr_spawn mr_event_time
execute if score #mr_spawn mr_event_chance matches 2.. run function mr_b:random_event/event_check
execute if score #mr_spawn mr_event_chance matches 2.. run scoreboard players reset #mr_spawn mr_event_chance

execute if score #mr_spawn mr_event_meteor_dur matches 1.. run scoreboard players remove #mr_spawn mr_event_meteor_dur 1
execute if score #mr_spawn mr_event_meteor_dur matches 1.. run scoreboard players add #mr_spawn mr_event_meteor_freq 1
execute if score #mr_spawn mr_event_meteor_dur matches ..0 run scoreboard players reset #mr_spawn mr_event_meteor_dur
execute if score #mr_spawn mr_event_meteor_freq matches 100.. run function mr_b:random_event/base_event/meteor/meteor_spawn
execute if score #mr_spawn mr_event_meteor_freq matches 100.. run scoreboard players reset #mr_spawn mr_event_meteor_freq

execute unless score #mr_spawn mr_wave_dlc matches 2 run effect give @n[limit=999,team=rift_party] glowing 1 0 true

execute if entity @s[tag=hemorrhage_active] run scoreboard players remove #mr_spawn mr_event_hemo_time 1
execute if entity @s[tag=hemorrhage_active] if score #mr_spawn mr_event_hemo_time matches ..0 run tag @s remove hemorrhage_active
execute if score #mr_spawn mr_event_hemo_time matches ..0 run scoreboard players reset #mr_spawn mr_event_hemo_time
execute if entity @s[tag=hemorrhage_active] as @e[nbt={HurtTime:9s}] run tag @s add mr_bleed
execute if entity @s[tag=hemorrhage_active] as @e[nbt={HurtTime:9s}] run scoreboard players set @s mr_effect_bleed_time 50
execute if entity @s[tag=hemorrhage_active] as @e[nbt={HurtTime:9s},tag=!bleed_hit] run scoreboard players add @s mr_effect_bleed_stack 1


execute if entity @e[tag=boss,limit=1] run tag @s add boss_alive
execute if entity @s[tag=boss_alive] run function mr_b:boss/bar/sweep
execute unless entity @e[tag=boss,limit=1] if entity @s[tag=boss_alive] run function mr_b:boss/boss_down
execute unless entity @e[tag=boss,limit=1] run tag @s remove boss_alive


execute if score #mr_spawn mr_wave > #mr_spawn mr_wave_cap if score @s mr_enemy_count matches 0 if entity @n[limit=999,tag=party_alive] run function mr_b:enemy_wave/floor_clear

execute if entity @s[tag=backroom_map_origin_world_exclusive] run function mr_b:world_origin_exclusive/backrooms/backroom


#objective
execute if score @s[tag=!objective_active,tag=!objective_finished,tag=objectives_allowed] mr_wave matches 1.. if score @s mr_enemy_count matches ..60 if entity @e[tag=wave_mob] run function mr_b:objective/obj_check
execute if entity @s[tag=objective_active_force] if score #mr_spawn mr_wave <= #mr_spawn mr_wave_cap run scoreboard players add #mr_spawn mr_obj_endless 1
execute if entity @s[tag=objective_active_force] if score #mr_spawn mr_obj_endless matches 250.. run function mr_b:enemy_wave/endless_spawn
execute if entity @s[tag=objective_active_force] if score #mr_spawn mr_obj_endless matches 250.. run scoreboard players reset #mr_spawn mr_obj_endless

execute if entity @s[tag=objective_active_force] if score #mr_spawn mr_obj_count matches ..0 run function mr_b:objective/spawning_disable

execute if entity @s[tag=obj_storm] at @s run function mr_b:objective/storm/storm

execute if entity @s[tag=obj_extract] at @s run function mr_b:objective/extract/vfx
execute if entity @s[tag=obj_extract] if items entity @a[sort=nearest,team=rift_party,distance=..4.5,tag=!deposit_cd] container.* ancient_debris[custom_data~{extract_item:true}] run function mr_b:objective/extract/deposit

execute if entity @s[tag=!obj_extract] if entity @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{extract_item:true}}}}] run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{extract_item:true}}}}]




#execute if entity @s[tag=wave_starting] unless entity @a[scores={mr_enchant_lily_time=1..}] run scoreboard objectives setdisplay sidebar.team.green mr_shop_player_currency
#execute if entity @s[tag=run_ongoing] unless entity @a[scores={mr_enchant_lily_time=1..}] run scoreboard objectives setdisplay sidebar.team.green mr_shop_player_currency

#test
#------------------------------------------------------- [ MENU TOGGLES ] ------------------------------------------------------- 


execute if score #mr_spawn mr_player_misc_setting_1 matches 1.. run tag @s add event_guaranteed
execute if score #mr_spawn mr_player_misc_setting_2 matches 1.. run tag @s add endless_enabled
execute if score #mr_spawn mr_player_misc_setting_3 matches 1.. run tag @s remove announce_event
execute if score #mr_spawn mr_player_misc_setting_4 matches 1.. run tag @s add objectives_allowed
execute if score #mr_spawn mr_player_misc_setting_5 matches 1.. run tag @s add boogie_enabled
execute if score #mr_spawn mr_player_misc_setting_6 matches 1.. run tag @s add poop_enabled
execute if score #mr_spawn mr_player_misc_setting_7 matches 1.. run tag @s add vape_enabled
execute if score #mr_spawn mr_player_misc_setting_8 matches 1.. run tag @s add silence_modifier_enabled



execute unless score #mr_spawn mr_player_misc_setting_1 matches 1.. run tag @s remove event_guaranteed
execute unless score #mr_spawn mr_player_misc_setting_2 matches 1.. run tag @s remove endless_enabled
execute unless score #mr_spawn mr_player_misc_setting_3 matches 1.. run tag @s add announce_event
execute unless score #mr_spawn mr_player_misc_setting_4 matches 1.. run tag @s remove objectives_allowed
execute unless score #mr_spawn mr_player_misc_setting_5 matches 1.. run tag @s remove boogie_enabled
execute unless score #mr_spawn mr_player_misc_setting_6 matches 1.. run tag @s remove poop_enabled
execute unless score #mr_spawn mr_player_misc_setting_7 matches 1.. run tag @s remove vape_enabled
execute unless score #mr_spawn mr_player_misc_setting_8 matches 1.. run tag @s remove silence_modifier_enabled

# Riftshift is marker-owned and therefore ticks here.
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] run function mr_b:mechanics/modifiers/boogie/tick
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] run bossbar set riftshift_warning players @a[team=rift_party]
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] if score #mr_spawn mr_player_misc_setting_5 matches 1 run bossbar set riftshift_warning max 400
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] if score #mr_spawn mr_player_misc_setting_5 matches 2 run bossbar set riftshift_warning max 300
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] if score #mr_spawn mr_player_misc_setting_5 matches 3 run bossbar set riftshift_warning max 200
execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=boogie_enabled] store result bossbar riftshift_warning value run scoreboard players get #mr_spawn mr_mod_boogie_timer
execute unless data storage mr_b:main gamestate.run_ongoing run bossbar set riftshift_warning players @a[tag=test]
execute if data storage mr_b:main gamestate.run_ongoing unless entity @s[tag=boogie_enabled] run bossbar set riftshift_warning players @a[tag=test]

execute unless data storage mr_b:main gamestate.run_ongoing run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
execute if data storage mr_b:main gamestate.run_ongoing unless entity @s[tag=boogie_enabled] run scoreboard players set #mr_spawn mr_mod_boogie_timer 0

# Nether DLC global Hellfire cycle.
execute if data storage mr_b:main gamestate.run_ongoing if score #mr_spawn mr_wave_dlc matches 2 run function mr_b:random_event/dlc/nether/hellfire_tick
execute unless data storage mr_b:main gamestate.run_ongoing run scoreboard players set #mr_spawn mr_nether_hellfire_cycle 0
execute unless data storage mr_b:main gamestate.run_ongoing run tag @s remove hellfire_active
execute unless data storage mr_b:main gamestate.run_ongoing run bossbar set hellfire players @a[tag=test]
