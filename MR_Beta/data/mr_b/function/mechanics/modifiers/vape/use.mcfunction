# Called by the existing right-click advancement.
execute unless entity @s[tag=mr_vape_active] run return 0
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 1 if score @s mr_mod_vape_timer matches 400.. run return 0
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 2 if score @s mr_mod_vape_timer matches 300.. run return 0
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 3 if score @s mr_mod_vape_timer matches 200.. run return 0
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 1 run scoreboard players set @s mr_mod_vape_timer 399
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 2 run scoreboard players set @s mr_mod_vape_timer 299
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 3 run scoreboard players set @s mr_mod_vape_timer 199

# Clear only the withdrawal effects while the modifier is active.
execute if entity @s[tag=mr_vape_withdrawal] run effect give @s slowness 10 0 true
execute if entity @s[tag=mr_vape_withdrawal] run effect give @s weakness 10 1 true
execute if entity @s[tag=mr_vape_withdrawal] run attribute @s minecraft:movement_speed modifier remove mr_b:vape_slow
execute if entity @s[tag=mr_vape_withdrawal] run attribute @s minecraft:attack_speed modifier remove mr_b:vape_attack_speed


tag @s remove mr_vape_withdrawal

attribute @s minecraft:movement_speed modifier add mr_b:vape_speed 0.03 add_value
attribute @s minecraft:attack_damage modifier add mr_b:vape_damage 2 add_value

playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.7 1.4
playsound minecraft:entity.allay.item_given player @s ~ ~ ~ 0.7 1.4
playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.7 1.4
# Oxygen refill burst
particle minecraft:dust{color:[0.2,0.85,1],scale:1.2} ~ ~1 ~ 0.35 0.5 0.35 0.04 35 force @a
particle minecraft:cloud ~ ~1 ~ 0.3 0.4 0.3 0.06 12 force @a
particle minecraft:dust{color:[0.75,1,1],scale:0.7} ~ ~1 ~ 0.25 0.6 0.25 0.02 20 force @a
