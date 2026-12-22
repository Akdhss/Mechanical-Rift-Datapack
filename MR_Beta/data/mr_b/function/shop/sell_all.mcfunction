# warn-off execute-group
title @s actionbar {text:"-- All items SOLD --",bold:true,color:"dark_red"}

scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3
function mr_b:sfx/item_sold
scoreboard players set @s mr_shop_player_currency 1000
execute if score @s mr_relic_money matches 1 run scoreboard players add @s mr_shop_player_currency 150
execute if score @s mr_relic_money matches 2 run scoreboard players add @s mr_shop_player_currency 300
execute if score @s mr_relic_money matches 3 run scoreboard players add @s mr_shop_player_currency 450

scoreboard players reset @s mr_shop_item_set 


execute at @s if entity @s[tag=enchant_upgrade_active] run function mr_b:shop/enchant/upgrade_enchant/enchant_cleanse

attribute @s scale base reset
attribute @s knockback_resistance base reset


clear @s
execute if data storage mr_b:main gamestate.wave_starting if entity @e[name=player_spawn,tag=vape_enabled] run give @s minecraft:heavy_core[food={can_always_eat:1b,nutrition:1,saturation:1},custom_data={mr_vape:1b},custom_name=[{text:"Oxygen Canister",italic:false,color:"light_purple",bold:true}],lore=[{text:"Right-click periodically to maintain your oxygen levels.",italic:false,color:"gray"}],use_cooldown={seconds:1,cooldown_group:"nondroppable"},attribute_modifiers=[{type:entity_interaction_range,amount:0,operation:add_multiplied_total,id:"1796671309510"}],tooltip_display={hidden_components:[attribute_modifiers]},consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b}] 1

advancement grant @s only mr_b:inventory_check

tag @s remove selling_all
tag @s remove has_ultimate
tag @s remove ultimate_ready
tag @s remove ultimate_active
tag @s remove has_armor
tag @s remove item_set_bought
tag @s remove hailstorm_used
tag @s remove steel_garden_used
tag @s remove null_command_used
tag @s remove lily_consumed
tag @s remove determination_active
tag @s remove determination_used

tag @s remove blade_call_user
tag @s remove guiding_wind_user
tag @s remove desc_user
tag @s remove castle_user
tag @s remove sanc_user
tag @s remove frost_touch_user
tag @s remove whirlwind_user
tag @s remove blunt_cut_user
tag @s remove tour_de_force_user
tag @s remove tdf_active
tag @s remove hailstorm_user
tag @s remove steel_garden_user
tag @s remove null_command_user
tag @s remove eclipse_user
tag @s remove eclipse_used
tag @s remove eclipse_effect_used
tag @s remove headhunter_user
tag @s remove trademark_user

tag @s remove class_dps
tag @s remove class_tank
tag @s remove class_support
tag @s remove class_freemix
tag @s remove class_rich

scoreboard players reset @a mr_ability_castle_count
scoreboard players reset @a mr_ability_castle_cd
scoreboard players reset @a mr_ability_frost_touch_cd_refresh
scoreboard players reset @a mr_ability_frost_touch_count
scoreboard players reset @a mr_ability_sanc_cd
scoreboard players reset @a mr_ability_trademark_count
scoreboard players reset @a mr_ability_trademark_cd
scoreboard players reset @a mr_ability_sanc_cd
scoreboard players reset @a mr_ability_guide_kill
scoreboard players reset @a mr_ability_whirlwind_kill
scoreboard players reset @a mr_ability_blunt_kill
scoreboard players reset @a mr_ability_tdf_kill
function mr_b:ability/crossbow/tour_de_force/scope/reset
scoreboard players reset @a mr_ability_null_command_cd
scoreboard players reset @a mr_ability_steel_garden_cd
scoreboard players reset @a mr_ability_eclipse_cd

function mr_b:ability/spear/rendezvous/reset


advancement revoke @s only mr_b:item_set_shop/item_set_1
advancement revoke @s only mr_b:item_set_shop/item_set_2
advancement revoke @s only mr_b:item_set_shop/item_set_3
advancement revoke @s only mr_b:item_set_shop/item_set_4
advancement revoke @s only mr_b:item_set_shop/item_set_5
advancement revoke @s only mr_b:item_set_shop/item_set_6
advancement revoke @s only mr_b:item_set_shop/item_set_7
advancement revoke @s only mr_b:item_set_shop/item_set_8
advancement revoke @s only mr_b:item_set_shop/item_set_9
advancement revoke @s only mr_b:item_set_shop/item_set_10

attribute @s fall_damage_multiplier base reset

function mr_b:shop/book_const
tag @s remove has_rendezvous
tag @s remove has_headhunter
