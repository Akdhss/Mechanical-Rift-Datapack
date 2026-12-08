# Called for each player when a run starts with Oxygen enabled.
tag @s add mr_vape_active
tag @s remove mr_vape_withdrawal
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 1 run scoreboard players set @s mr_mod_vape_timer 999
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 2 run scoreboard players set @s mr_mod_vape_timer 699
execute if score @e[name=player_spawn,type=marker,limit=1] mr_player_misc_setting_7 matches 3 run scoreboard players set @s mr_mod_vape_timer 499

#give @s minecraft:heavy_core[food={can_always_eat:1b,nutrition:1,saturation:1},custom_data={mr_vape:1b},custom_name=[{text:"Oxygen Canister",italic:false,color:"light_purple",bold:true}],lore=[{text:"Right-click periodically to maintain your buffs.",italic:false,color:"gray"}],use_cooldown={seconds:1,cooldown_group:"nondroppable"},consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b}] 1


attribute @s minecraft:movement_speed modifier add mr_b:vape_speed 0.03 add_value
attribute @s minecraft:attack_damage modifier add mr_b:vape_damage 2 add_value
tellraw @s [{"text":"[ OXYGEN ] ","color":"light_purple","bold":true},{"text":"Replenish your oxygen supply periodically to maintain your enhancements.","color":"white"}]
