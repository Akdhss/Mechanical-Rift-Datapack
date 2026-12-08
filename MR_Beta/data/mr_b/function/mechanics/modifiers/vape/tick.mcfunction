# Runs as each living party member from rift_party_tick.
execute unless entity @s[tag=mr_vape_active] run return 0

execute if score @s mr_mod_vape_timer matches 1.. run scoreboard players remove @s mr_mod_vape_timer 1
execute if score @s mr_mod_vape_timer matches ..0 unless entity @s[tag=mr_vape_withdrawal] run function mr_b:mechanics/modifiers/vape/debuff

# Show remaining time in seconds while the buff is active.
execute store result storage mr_b:timer current_ticks float 1.0 run scoreboard players get @s mr_mod_vape_timer
execute store result score @s mr_mod_vape_display run compute entity @s float mr_b:second_convert

execute unless entity @e[name=player_spawn,type=marker,tag=poop_enabled] run title @s[tag=mr_vape_active] actionbar [{"text":"[ OXYGEN ] ","color":"aqua","bold":true},{"score":{"name":"@s","objective":"mr_mod_vape_display"},"color":"yellow"},{"text":"s","color":"yellow"}]

execute unless entity @e[name=player_spawn,type=marker,tag=poop_enabled] run title @s[tag=mr_vape_withdrawal] actionbar [{"text":"[ OXYGEN DEPLETED ] ","color":"red","bold":true}]

execute if score @s mr_mod_vape_timer matches 100 run tellraw @s [{"text":" Oxygen levels critically low..","color":"red","bold":true}]
execute if score @s mr_mod_vape_timer matches 100 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.65
execute if score @s mr_mod_vape_timer matches 95 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.5

execute if score @s mr_mod_vape_timer matches 60 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.65
execute if score @s mr_mod_vape_timer matches 55 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.5


execute if score @s mr_mod_vape_timer matches 20 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.65
execute if score @s mr_mod_vape_timer matches 15 run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 0.5
