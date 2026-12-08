# warn-off-file execute-group

scoreboard players add @s mr_obj_storm_duration 1

execute if score @s mr_obj_storm_duration matches ..599 as @a[distance=..45,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_inside
execute if score @s mr_obj_storm_duration matches 600..1199 as @a[distance=..35,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_inside
execute if score @s mr_obj_storm_duration matches 1200..1799 as @a[distance=..25,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_inside
execute if score @s mr_obj_storm_duration matches 1800.. as @a[distance=..15,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_inside

execute if score @s mr_obj_storm_duration matches ..599 as @a[distance=45..,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_effect
execute if score @s mr_obj_storm_duration matches 600..1199 as @a[distance=35..,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_effect
execute if score @s mr_obj_storm_duration matches 1200..1799 as @a[distance=25..,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_effect
execute if score @s mr_obj_storm_duration matches 1800.. as @a[distance=15..,team=rift_party,tag=!storm_affected] run function mr_b:objective/storm/storm_effect


execute if score @s mr_player_misc_setting_4 matches 1..3 if score @s mr_obj_storm_duration matches ..599 as @a[distance=40..45,team=rift_party] run title @s actionbar {text:"-- NEARING THE STORM BARRIER --",bold:true,color:"gold"}
execute if score @s mr_player_misc_setting_4 matches 1..3 if score @s mr_obj_storm_duration matches 600..1199 as @a[distance=30..35,team=rift_party] run title @s actionbar {text:"-- NEARING THE STORM BARRIER --",bold:true,color:"gold"}
execute if score @s mr_player_misc_setting_4 matches 1..3 if score @s mr_obj_storm_duration matches 1200..1799 as @a[distance=20..25,team=rift_party] run title @s actionbar {text:"-- NEARING THE STORM BARRIER --",bold:true,color:"gold"}
execute if score @s mr_player_misc_setting_4 matches 1..3 if score @s mr_obj_storm_duration matches 1800.. as @a[distance=10..15,team=rift_party] run title @s actionbar {text:"-- NEARING THE STORM BARRIER --",bold:true,color:"gold"}


execute if score @s mr_obj_storm_duration matches 600 run title @a[team=rift_party] title {text:"STORM WARNING",bold:true,color:"gold"}
execute if score @s mr_obj_storm_duration matches 600 run title @a[team=rift_party] subtitle {text:"The storm is closing in.",color:"yellow"}

execute if score @s mr_obj_storm_duration matches 1200 run title @a[team=rift_party] title {text:"STORM WARNING",bold:true,color:"gold"}
execute if score @s mr_obj_storm_duration matches 1200 run title @a[team=rift_party] subtitle {text:"The storm is advancing.",color:"yellow"}

execute if score @s mr_obj_storm_duration matches 1800 run title @a[team=rift_party] title {text:"STORM WARNING",bold:true,color:"red"}
execute if score @s mr_obj_storm_duration matches 1800 run title @a[team=rift_party] subtitle {text:"The storm is closing rapidly.",color:"red"}


execute at @s run function mr_b:objective/storm/storm_vfx

# BOSSBAR
execute store result bossbar minecraft:obj_storm value run scoreboard players get @s mr_obj_storm_duration

# END STORM
execute if score @s mr_obj_storm_duration matches 2400.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_4 matches 1 run function mr_b:objective/storm/event_end
execute if score @s mr_obj_storm_duration matches 3000.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_4 matches 2 run function mr_b:objective/storm/event_end
execute if score @s mr_obj_storm_duration matches 3600.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_4 matches 3 run function mr_b:objective/storm/event_end
