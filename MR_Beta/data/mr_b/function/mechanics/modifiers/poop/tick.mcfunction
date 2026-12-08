# Runs as each living party member from rift_party_tick.
execute unless score @s mr_mod_poop_pressure matches 0.. run scoreboard players set @s mr_mod_poop_pressure 0
execute unless score @s mr_mod_poop_timer matches 0.. run scoreboard players set @s mr_mod_poop_timer 0

scoreboard players add @s mr_mod_poop_timer 1

# When Overpressure and Oxygen are both enabled, start the Oxygen cycle with the first pressure cycle.
execute if entity @e[name=player_spawn,type=marker,tag=vape_enabled] unless entity @s[tag=mr_vape_active] run function mr_b:mechanics/modifiers/vape/start

# Pressure rises by 1 every second while standing.
execute unless predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_6 matches 1 run scoreboard players add @s mr_mod_poop_pressure 2
execute unless predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_6 matches 2 run scoreboard players add @s mr_mod_poop_pressure 3
execute unless predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_6 matches 3 run scoreboard players add @s mr_mod_poop_pressure 4
# Sneaking relieves 5 pressure every second.
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run scoreboard players remove @s mr_mod_poop_pressure 10
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.8 0.7
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run particle minecraft:cloud ~ ~0.5 ~ 0.45 0.35 0.45 0.12 25 force @a
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run particle minecraft:dust{color:[0.9,0.95,1],scale:1.5} ~ ~0.5 ~ 0.35 0.4 0.35 0.08 35 force @a
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run particle minecraft:smoke ~ ~0.5 ~ 0.3 0.3 0.3 0.06 12 force @a
execute if predicate mr_b:wind_bolt if score @s mr_mod_poop_timer matches 15.. run particle minecraft:poof ~ ~0.5 ~ 0.25 0.25 0.25 0.08 8 force @a

execute if score @s mr_mod_poop_timer matches 15.. run scoreboard players set @s mr_mod_poop_timer 0
execute if score @s mr_mod_poop_pressure matches ..0 run scoreboard players set @s mr_mod_poop_pressure 0
# One warning cue when pressure first enters the high-pressure range.
execute if score @s mr_mod_poop_pressure matches 70..80 unless score @s mr_mod_poop_warning matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 0.9 0.75
execute if score @s mr_mod_poop_pressure matches 70..80 unless score @s mr_mod_poop_warning matches 1 run tellraw @s [{"text":"[ PRESSURE ] ","color":"gold","bold":true},{"text":"Pressure is dangerously high.","color":"yellow"}]
execute if score @s mr_mod_poop_pressure matches 70..80 run scoreboard players set @s mr_mod_poop_warning 1
execute if score @s mr_mod_poop_pressure matches ..69 run scoreboard players set @s mr_mod_poop_warning 0



execute if score @s mr_mod_poop_pressure matches 0..9 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"","color":"yellow","bold":true},{"text":"░░░░░░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 10..19 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█","color":"yellow","bold":true},{"text":"░░░░░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 20..29 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██","color":"yellow","bold":true},{"text":"░░░░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 30..39 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███","color":"yellow","bold":true},{"text":"░░░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 40..49 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████","color":"yellow","bold":true},{"text":"░░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 50..59 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████","color":"yellow","bold":true},{"text":"░░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 60..69 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██████","color":"yellow","bold":true},{"text":"░░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 70..79 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███████","color":"yellow","bold":true},{"text":"░░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 80..89 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████████","color":"yellow","bold":true},{"text":"░░","color":"gray"}]
execute if score @s mr_mod_poop_pressure matches 90..99 run title @s actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████████","color":"yellow","bold":true},{"text":"░","color":"gray"}]

execute store result storage mr_b:timer current_ticks float 1.0 run scoreboard players get @s mr_mod_vape_timer
execute store result score @s mr_mod_vape_display run compute entity @s float mr_b:second_convert

execute if score @s mr_mod_poop_pressure matches 0..9 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"","color":"yellow","bold":true},{"text":"░░░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]
execute if score @s mr_mod_poop_pressure matches 10..19 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█","color":"yellow","bold":true},{"text":"░░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 20..29 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██","color":"yellow","bold":true},{"text":"░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 30..39 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███","color":"yellow","bold":true},{"text":"░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 40..49 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████","color":"yellow","bold":true},{"text":"░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 50..59 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████","color":"yellow","bold":true},{"text":"░░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 60..69 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██████","color":"yellow","bold":true},{"text":"░░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 70..79 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███████","color":"yellow","bold":true},{"text":"░░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 80..89 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████████","color":"yellow","bold":true},{"text":"░░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute if score @s mr_mod_poop_pressure matches 90..99 run title @s[tag=mr_vape_active] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████████","color":"yellow","bold":true},{"text":"░","color":"gray"},{"text":"  |  [ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]


execute if score @s mr_mod_poop_pressure matches 0..9 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"","color":"yellow","bold":true},{"text":"░░░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ] ","color":"dark_red","bold":true}]
execute if score @s mr_mod_poop_pressure matches 10..19 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█","color":"yellow","bold":true},{"text":"░░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 20..29 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██","color":"yellow","bold":true},{"text":"░░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 30..39 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███","color":"yellow","bold":true},{"text":"░░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 40..49 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████","color":"yellow","bold":true},{"text":"░░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 50..59 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████","color":"yellow","bold":true},{"text":"░░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 60..69 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"██████","color":"yellow","bold":true},{"text":"░░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 70..79 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"███████","color":"yellow","bold":true},{"text":"░░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 80..89 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"████████","color":"yellow","bold":true},{"text":"░░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]

execute if score @s mr_mod_poop_pressure matches 90..99 run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ PRESSURE ] ","color":"green","bold":true},{"text":"█████████","color":"yellow","bold":true},{"text":"░","color":"gray"},{"text":"  |  [ OXYGEN DEPLETED ]","color":"dark_red","bold":true}]



execute if score @s mr_mod_poop_pressure matches 100.. run function mr_b:mechanics/modifiers/poop/explode
