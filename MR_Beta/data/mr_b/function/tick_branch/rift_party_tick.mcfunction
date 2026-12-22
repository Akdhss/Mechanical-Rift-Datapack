# warn-off-file execute-group
# Relic state is player-owned and persists like the player's saved Risk-related settings.
execute unless entity @s[tag=mr_relic_initialized] run function mr_b:mechanics/relic/initialize
execute if entity @s[tag=mr_relic_initialized] unless score @s mr_relic_rev_saved = #mr_spawn mr_relic_rev run function mr_b:mechanics/relic/reset_from_risk
execute if entity @s[tag=mr_relic_applied] unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting run function mr_b:mechanics/relic/clear
execute if entity @s[tag=mr_relic_applied] run function mr_b:mechanics/relic/passive_tick

scoreboard players enable @s mr_party_kick_vote
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type
# warn-off-file execute-group


execute if score @s mr_enchant_lily_hp matches 1.. run scoreboard players remove @s mr_enchant_lily_hp 1
execute if score @s mr_enchant_lily_hp matches 100 run attribute @s max_health modifier remove lily_max_health_decay
execute if score @s mr_enchant_lily_hp matches 100 run attribute @s max_health modifier add lily_max_health_decay -.4 add_multiplied_total
execute if score @s mr_enchant_lily_hp matches 80 run attribute @s max_health modifier remove lily_max_health_decay
execute if score @s mr_enchant_lily_hp matches 80 run attribute @s max_health modifier add lily_max_health_decay -.3 add_multiplied_total
execute if score @s mr_enchant_lily_hp matches 60 run attribute @s max_health modifier remove lily_max_health_decay
execute if score @s mr_enchant_lily_hp matches 60 run attribute @s max_health modifier add lily_max_health_decay -.2 add_multiplied_total
execute if score @s mr_enchant_lily_hp matches 40 run attribute @s max_health modifier remove lily_max_health_decay
execute if score @s mr_enchant_lily_hp matches 40 run attribute @s max_health modifier add lily_max_health_decay -.1 add_multiplied_total
execute if score @s mr_enchant_lily_hp matches ..0 run attribute @s max_health modifier remove lily_max_health_decay
execute if score @s mr_enchant_lily_hp matches ..0 run scoreboard players reset @s mr_enchant_lily_hp
execute if score @s mr_enchant_lily_time matches 1.. run scoreboard players remove @s mr_enchant_lily_time 1
execute if score @s mr_enchant_lily_time matches ..0 run function mr_b:enchant/armor/chestplate/lily/lily_proc

execute if score @s mr_enchant_lily_time matches 1.. store result storage mr_b:timer current_ticks float 1.0 run scoreboard players get @s mr_enchant_lily_time
execute if score @s mr_enchant_lily_time matches 1.. store result score @s mr_enchant_lily_time_display run compute entity @s float mr_b:second_convert

execute if entity @s[tag=party_alive] if data storage mr_b:main gamestate.run_ongoing run clear @s glass_bottle

execute if entity @s[tag=hailstorm_buff] run tag @s remove hailstorm_buff





execute if score @s mr_enemy_credit_drop matches 8.. run function mr_b:enemy_wave/enemy_credit_drop
execute unless score @s mr_shop_player_currency_check = @s mr_shop_player_currency run function mr_b:shop/credit_check
scoreboard players operation @s mr_shop_player_currency_check = @s mr_shop_player_currency

scoreboard players enable @s mr_shop_book_index
execute unless score @s mr_shop_book_index = .shop mr_shop_book_index run function mr_b:shop/book_index
execute if score @s mr_trap_placement_cooldown matches 1.. run scoreboard players remove @s mr_trap_placement_cooldown 1
execute if score @s mr_trap_placement_cooldown matches ..0 run scoreboard players reset @s mr_trap_placement_cooldown
execute if entity @s[tag=enchant_upgrade_active] run scoreboard players add @s mr_player_enchant_time 1
execute if entity @s[tag=enchant_upgrade_active] if score @s mr_player_enchant_time matches 400.. at @s run function mr_b:shop/enchant/upgrade_enchant/enchant_cleanse

# bow cooldowns (see mr_b:bow/cooldown/*): only the ones that are running do any work
execute if score @s mr_enchant_debil_time matches 1.. run function mr_b:bow/cooldown/debilitation
execute if score @s mr_enchant_aether_time matches 1.. run function mr_b:bow/cooldown/aetherline
execute if score @s mr_enchant_sonic_time matches 1.. run function mr_b:bow/cooldown/sonic_boom

execute if score @s mr_enchant_coal_cd matches 1.. run scoreboard players remove @s mr_enchant_coal_cd 1
execute if score @s mr_enchant_coal_cd matches 1 at @s run function mr_b:enchant/bow/coalescence/coal_ready
execute if score @s mr_enchant_coal_cd matches ..0 run scoreboard players reset @s mr_enchant_coal_cd



execute if items entity @s armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/determination/determination"}]] at @s[tag=determination_active] run function mr_b:enchant/armor/chestplate/determination/determination_tick

execute unless items entity @s armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/determination/determination"}]] at @s[tag=determination_active] run function mr_b:enchant/armor/chestplate/determination/determination_expire


execute if entity @s[tag=party_dead,gamemode=!spectator] run gamemode spectator

execute if entity @s[tag=class_rich] run item modify entity @s armor.head mr_b:repair
execute if entity @s[tag=class_rich] run item modify entity @s armor.chest mr_b:repair
execute if entity @s[tag=class_rich] run item modify entity @s armor.legs mr_b:repair
execute if entity @s[tag=class_rich] run item modify entity @s armor.feet mr_b:repair

execute at @e[name=player_spawn,type=marker] if entity @s[team=rift_party,distance=..6,tag=party_alive] run advancement grant @s only mr_b:shop_setting/shop_enable
execute at @e[name=player_spawn,type=marker] if entity @s[team=rift_party,distance=6.25..,tag=party_alive] run advancement grant @s only mr_b:shop_setting/shop_disable

execute if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/axe/ratio/ratio"}]] at @s if entity @e[team=rift_enemy,tag=!mr_ratio_target,distance=..10] run scoreboard players add @s mr_enchant_ratio_time 1
execute if score @s[tag=blunt_cut_user,tag=ultimate_active] mr_enchant_ratio_time matches 55 run function mr_b:enchant/axe/ratio/ratio_mark_apply
execute if score @s mr_enchant_ratio_time matches 110 run function mr_b:enchant/axe/ratio/ratio_mark_apply

execute if score @s[tag=!overtime_active] mr_enchant_overtime_kill matches 30.. run function mr_b:enchant/armor/chestplate/overtime/overtime_effect
execute if entity @s[tag=overtime_active] run scoreboard players add @s mr_enchant_overtime_effect 1
execute if entity @s[tag=overtime_active] if score @s mr_enchant_overtime_effect matches 30.. run function mr_b:enchant/armor/chestplate/overtime/overtime_effect
execute unless items entity @s armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/overtime/overtime"}]] run scoreboard players reset @s mr_enchant_overtime_kill

execute if entity @s[tag=!party_alive,tag=!party_dead] if score @s ready_state matches 1 at @s run particle dust{color:[0.0,0.84,0.14],scale:1} ~ ~2.5 ~ 0 0 0 0 1
execute if entity @s[tag=!party_alive,tag=!party_dead] if score @s ready_state matches 0 at @s run particle dust{color:[0.84,0.0,0.0],scale:1} ~ ~2.5 ~ 0 0 0 0 1

execute if data storage mr_b:main gamestate.run_ongoing if entity @s[tag=party_alive] if score @s player_death matches 1.. at @s run function mr_b:mechanics/active_death

execute if entity @s[tag=party_healthy] if score @s mr_player_hp matches ..10 run function mr_b:player/critical_health_announcement
execute if entity @s[tag=!party_healthy] if score @s mr_player_hp matches 11.. run function mr_b:player/critical_health_revoke

execute if score @s mr_ability_blunt_cd matches 1.. run scoreboard players remove @s mr_ability_blunt_cd 1

bossbar set silence_effect players @a[tag=silenced]
bossbar set cold_effect players @a[tag=mr_cold,tag=!mr_freeze]
bossbar set freeze_effect players @a[tag=mr_freeze]
bossbar set bind_effect players @a[tag=mr_bind]
bossbar set ratio_effect players @a[tag=mr_ratio_target]
bossbar set bleed_effect players @a[tag=mr_bleed]
bossbar set stun_effect players @a[tag=mr_stun]
bossbar set disarm_effect players @a[tag=mr_disarm]
bossbar set afterburn_effect players @a[tag=mr_afterburn]

bossbar set double_tap_time players @a[tag=double_tap_active,tag=!double_tap_shield_active]
bossbar set double_tap_time_active players @a[tag=double_tap_shield_active]

execute unless score @s mr_effect_bind_time matches 0.. run scoreboard players set @s mr_effect_bind_time 0
execute unless score @s mr_effect_cold_time matches 0.. run scoreboard players set @s mr_effect_cold_time 0
execute unless score @s mr_effect_silence_time matches 0.. run scoreboard players set @s mr_effect_silence_time 0
execute unless score @s mr_effect_bleed_time matches 0.. run scoreboard players set @s mr_effect_bleed_time 0
execute unless score @s mr_effect_stun_time matches 0.. run scoreboard players set @s mr_effect_stun_time 0
execute unless score @s mr_effect_disarm_time matches 0.. run scoreboard players set @s mr_effect_disarm_time 0



execute if data storage mr_b:main gamestate.run_ongoing if entity @e[tag=wave_mob] run bossbar set wave_progress players @a[team=rift_party]






execute unless items entity @s hotbar.8 *[minecraft:custom_data~{lobby_launcher:1b}] run clear @s *[minecraft:custom_data~{lobby_launcher:1b}]


execute if entity @e[name=player_spawn,type=marker] unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting run item replace entity @s hotbar.8 with nether_star[food={can_always_eat:1b,nutrition:0,saturation:0},consumable={consume_seconds:99999,animation:none},use_cooldown={seconds:1,cooldown_group:menu_item},custom_name=[{"text":"Lobby Menu","italic":false}],lore=[{text:"Hold this, then right-click the chest minecart.",italic:false,color:"gray"}],rarity=epic,attribute_modifiers=[{type:block_interaction_range,amount:-4.5,slot:mainhand,operation:add_value,id:"1780659174736"}],custom_data={lobby_launcher:1b}]

execute if entity @e[name=player_spawn,type=marker] unless data storage mr_b:main gamestate.run_ongoing unless data storage mr_b:main gamestate.wave_starting run advancement revoke @s only mr_b:lobby_setting
execute if score @s mr_player_invite_id matches 0 run scoreboard players add @s mr_player_invite_expire 1
execute if items entity @s player.cursor *[minecraft:custom_data~{lobby_launcher:1b}] run item replace entity @s player.cursor with minecraft:air



execute if data storage mr_b:main gamestate.wave_starting as @e[type=item] at @s on origin run data modify entity @e[sort=nearest,limit=1,type=item] Owner set from entity @s UUID
execute if data storage mr_b:main gamestate.wave_starting as @e[type=item] run data modify entity @s PickupDelay set value 0s

execute if entity @s[team=rift_party,tag=ultimate_active] run function mr_b:general/ability/ultimate_active
execute if entity @s[team=rift_party,tag=ultimate_ready] run function mr_b:general/ability/ultimate_active

execute at @s if entity @e[name=hail_mary,distance=..20,type=armor_stand] run title @s actionbar {text:"!!!!!",bold:true,color:"red"}

execute if entity @s[tag=jousting] at @s run function mr_b:enchant/spear/joust_active
execute if entity @s[tag=alacrity_cooldown] if score @s mr_enchant_alacrity_cd matches ..0 run title @s actionbar [{text:"-- Alacrity Ready! --",color:"gold"}]
execute if entity @s[tag=alacrity_cooldown] if score @s mr_enchant_alacrity_cd matches ..0 at @s run function mr_b:sfx/skill_ready
execute if entity @s[tag=alacrity_cooldown] if score @s mr_enchant_alacrity_cd matches ..0 run tag @s remove alacrity_cooldown
execute if score @s mr_enchant_alacrity_cd matches 1.. run scoreboard players remove @s mr_enchant_alacrity_cd 1
execute if score @s mr_enchant_blade_call_count matches 1.. if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/sword/blade_call/blade_call"}]] at @s anchored eyes run function mr_b:vfx/blade_call_count

execute if items entity @s armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/survivor/survivor"}]] run function mr_b:enchant/armor/chestplate/survivor/survivor_apply
execute unless items entity @s armor.chest *[enchantments~[{enchantments:"mr_b:armor/chest/survivor/survivor"}]] run function mr_b:enchant/armor/chestplate/survivor/survivor_expire


execute if entity @s[tag=desc_land] at @s run function mr_b:vfx/desc_land
execute if entity @s[tag=desc_activate] at @s if block ~ ~-.1 ~ air run function mr_b:vfx/desc_fly
execute if entity @s[tag=desc_land] at @s unless block ~ ~-.1 ~ air run function mr_b:ability/spear/descension/desc_land
execute if entity @s[tag=desc_activate] run scoreboard players add @s mr_ability_desc_time 1

execute if entity @s[tag=desc_activate] unless block ~ ~2 ~ air run function mr_b:ability/spear/descension/desc_fall
execute if entity @s[tag=desc_activate] unless block ~ ~1.7 ~.15 air run function mr_b:ability/spear/descension/desc_fall
execute if entity @s[tag=desc_activate] unless block ~ ~1.7 ~-.15 air run function mr_b:ability/spear/descension/desc_fall
execute if entity @s[tag=desc_activate] unless block ~.15 ~1.7 ~ air run function mr_b:ability/spear/descension/desc_fall
execute if entity @s[tag=desc_activate] unless block ~-.15 ~1.7 ~ air run function mr_b:ability/spear/descension/desc_fall



execute if entity @s[tag=desc_activate] if score @s mr_ability_desc_time matches 30.. run function mr_b:ability/spear/descension/desc_fall
execute if entity @s[tag=desc_user] if score @s mr_ability_desc_refresh matches 20.. run function mr_b:ability/spear/descension/desc_refresh

execute if entity @s[tag=sanc_finish] if score .blessing mr_ability_sanc_count matches 4 run function mr_b:ability/sword/sanctuary/sanc_fall

execute store result score @s mr_ability_guide_charge run clear @s potion[potion_contents={custom_color:9078660}] 0
execute if score @s mr_ability_guide_cd matches 1.. run scoreboard players remove @s mr_ability_guide_cd 1
execute if score @s mr_ability_guide_cd matches 1.. at @s run particle cloud ~ ~1 ~ .4 .3 .4 0 10 force
execute if score @s mr_ability_guide_cd matches 0 run scoreboard players reset @s mr_ability_guide_cd

execute if score @s[tag=guiding_wind_user] mr_ability_guide_charge matches ..1 if entity @s[tag=guiding_wind_user] run scoreboard players add @s mr_ability_guide_cd_recharge 1
execute if score @s[tag=guiding_wind_user] mr_ability_guide_charge matches ..1 if score @s[tag=guiding_wind_user] mr_ability_guide_cd_recharge matches 27.. run scoreboard players add @s mr_ability_guide_kill 1
execute if score @s[tag=guiding_wind_user] mr_ability_guide_charge matches ..1 if score @s[tag=guiding_wind_user] mr_ability_guide_cd_recharge matches 27.. run scoreboard players reset @s mr_ability_guide_cd_recharge

execute if score @s[tag=guiding_wind_user] mr_ability_guide_charge matches 3.. run clear @s potion[potion_contents={custom_color:9078660}] 1
execute if score @s[tag=guiding_wind_user] mr_ability_guide_charge matches 2 run scoreboard players reset @s mr_ability_guide_kill


execute if entity @s[tag=blade_call_user] if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/sword/blade_call/blade_call"}]] run effect give @s weakness 1 255 true
execute if entity @s[tag=blade_call_user] if score @s mr_enchant_blade_call_kill_ult matches 20.. run function mr_b:enchant/sword/blade_call/blade_call_give
execute if entity @s[tag=guiding_wind_user] at @s if score @s mr_ability_guide_kill matches 15.. run function mr_b:ability/sword/guiding_wind/guiding_wind_give

execute if entity @s[tag=item_set_bought] run function mr_b:shop/item_sets/set_stat

execute if score @s mr_ability_castle_time matches 1.. run scoreboard players remove @s mr_ability_castle_time 1
execute if score @s mr_ability_castle_time matches ..0 run scoreboard players reset @s mr_ability_castle_time
execute if entity @s[tag=castle_user] if score @s mr_ability_castle_cd matches 1.. run scoreboard players remove @s mr_ability_castle_cd 1
execute if entity @s[tag=castle_user] if score @s mr_ability_castle_cd matches ..0 run function mr_b:ability/shield/castle/castle_refresh

execute if score @s mr_ability_sanc_cd_ability matches 1.. run scoreboard players remove @s mr_ability_sanc_cd_ability 1
execute if score @s mr_ability_sanc_cd_ability matches ..0 at @s run function mr_b:sfx/skill_ready
execute if score @s mr_ability_sanc_cd_ability matches ..0 run title @s actionbar [{text:"-- Comet Fall Ready! --",color:"gold"}]
execute if score @s mr_ability_sanc_cd_ability matches ..0 run scoreboard players reset @s mr_ability_sanc_cd_ability
execute if entity @s[tag=sanc_user] if score @s mr_ability_sanc_cd matches 1.. run scoreboard players remove @s mr_ability_sanc_cd 1
execute if entity @s[tag=sanc_user] if score @s mr_ability_sanc_cd matches ..0 run function mr_b:ability/sword/sanctuary/sanc_refresh

# Last Shot: Trademark charge regeneration (one charge every 500 ticks)
execute if entity @s[tag=trademark_user] if score @s mr_ability_trademark_count matches 1.. if score @s mr_ability_trademark_cd matches 1.. run scoreboard players remove @s mr_ability_trademark_cd 1
execute if entity @s[tag=trademark_user] if score @s mr_ability_trademark_count matches 1.. if score @s mr_ability_trademark_cd matches ..0 run function mr_b:ability/trap/trademark/refresh

execute if score @s mr_ability_whirlwind_cd matches 1.. run scoreboard players remove @s mr_ability_whirlwind_cd 1
execute if score @s mr_ability_whirlwind_cd matches 1.. at @s as @n[distance=..4.5,tag=!mr_ratio_target,team=rift_enemy,limit=999] run function mr_b:ability/axe/cleaving_whirlwind/whirlwind_push
execute if score @s mr_ability_whirlwind_cd matches 1.. at @s run particle cloud ~ ~1 ~ .4 .3 .4 0 10 force
execute if score @s mr_ability_whirlwind_cd matches 0 run scoreboard players reset @s mr_ability_whirlwind_cd
execute if entity @s[tag=whirlwind_user] at @s if score @s mr_ability_whirlwind_kill matches 10.. run function mr_b:ability/axe/cleaving_whirlwind/whirlwind_give
execute if entity @s[tag=blunt_cut_user] if score @s mr_ability_blunt_kill matches 20.. run function mr_b:ability/axe/blunt_cut/blunt_cut_give

execute if entity @s[tag=tour_de_force_user] if score @s mr_ability_tdf_kill matches 30.. run function mr_b:ability/crossbow/tour_de_force/give
execute if entity @s[tag=tour_de_force_user] run function mr_b:ability/crossbow/tour_de_force/tick

execute if entity @s[tag=double_tap_user] if score @s mr_ability_double_tap_kill matches 15.. run function mr_b:ability/shield/double_tap/double_tap_give
execute if entity @s[tag=double_tap_active] if score @s mr_ability_double_tap_kill matches 1.. run function mr_b:ability/shield/double_tap/shield/kill_create
execute if entity @s[tag=double_tap_active] if score @s mr_ability_double_tap_time matches 1.. at @s run function mr_b:ability/shield/double_tap/shield/effect

execute if score @s mr_ability_double_tap_kill_cd matches 1.. run scoreboard players remove @s mr_ability_double_tap_kill_cd 1

execute if score @s mr_ability_contingency_cd matches 1.. run scoreboard players remove @s mr_ability_contingency_cd 1
execute if score @s mr_ability_contingency_cd matches ..0 run scoreboard players reset @s mr_ability_contingency_cd

execute if score @s mr_ability_frost_touch_cd matches 1.. run scoreboard players remove @s mr_ability_frost_touch_cd 1
execute if entity @s[tag=frost_touch_user] if score @s mr_ability_frost_touch_cd_refresh matches 1.. run scoreboard players remove @s mr_ability_frost_touch_cd_refresh 1
execute if entity @s[tag=frost_touch_user] if score @s mr_ability_frost_touch_cd_refresh matches ..0 run function mr_b:ability/sword/frost_touch/frost_touch_refresh
execute if entity @s[tag=hailstorm_user,tag=hailstorm_used] if score @s mr_ability_hailstorm_cd matches ..0 run function mr_b:ability/domain/hailstorm/hailstorm_give
execute if entity @s[tag=hailstorm_user,tag=hailstorm_used] if score @s mr_ability_hailstorm_cd matches 1.. run scoreboard players remove @s mr_ability_hailstorm_cd 1

execute if score @s mr_throwable_impact_cd matches 1.. run scoreboard players remove @s mr_throwable_impact_cd 1
execute if score @s mr_throwable_impact_cd matches ..0 run scoreboard players reset @s mr_throwable_impact_cd


execute if entity @s[tag=weapon_upgrade_active,predicate=mr_b:wind_bolt] at @s run function mr_b:shop/upgrade/weapon_enhance
execute if entity @s[tag=armor_upgrade_active] at @s run function mr_b:shop/upgrade/armor_enhance
execute if entity @s[tag=weapon_upgrade_active] at @s run particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ .35 .5 .35 0 2
execute if entity @s[tag=enchant_upgrade_active] at @s run particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ .35 .5 .35 0 2
execute if entity @s[tag=enchant_upgrade_active,predicate=mr_b:wind_bolt] at @s run function mr_b:shop/enchant/upgrade_enchant/enchant_upgrade

execute if score @s mr_armor_upgrade_cooldown matches 1.. run scoreboard players remove @s mr_armor_upgrade_cooldown 1


execute if entity @s[tag=party_dead,tag=casting_domain,tag=!domain_immune] run function mr_b:ability/domain/domain_interrupt
execute if entity @s[team=rift_party,tag=casting_domain] run scoreboard players remove @s mr_domain_wind_up 1
execute if entity @s[team=rift_party,tag=casting_domain] run function mr_b:ability/domain/domain_cast


execute unless items entity @s weapon.* *[custom_data~{scope_available:true}] if score @s mr_player_scope_toggle matches 1.. run scoreboard players reset @s mr_player_scope_toggle
execute unless items entity @s weapon.* *[custom_data~{scope_available:true}] run attribute @s movement_speed modifier remove scope_mvspd 


execute if entity @s[tag=agile_active] unless items entity @s armor.feet *[enchantments~[{enchantments:"mr_b:armor/feet/agile/agile"}]] run function mr_b:enchant/armor/boots/agile/agile_expire


execute if entity @s[tag=steel_garden_user,tag=steel_garden_used] if score @s mr_ability_steel_garden_cd matches ..0 run function mr_b:ability/domain/steel_garden/give
execute if entity @s[tag=steel_garden_user,tag=steel_garden_used] if score @s mr_ability_steel_garden_cd matches 1.. run scoreboard players remove @s mr_ability_steel_garden_cd 1

execute if entity @s[tag=null_command_user,tag=null_command_used] if score @s mr_ability_null_command_cd matches ..0 run function mr_b:ability/domain/null_command/give
execute if entity @s[tag=null_command_user,tag=null_command_used] if score @s mr_ability_null_command_cd matches 1.. run scoreboard players remove @s mr_ability_null_command_cd 1
execute if score @s mr_ability_null_command_pulse matches 1.. run function mr_b:voiceline/domain_null_command

execute if entity @s[tag=eclipse_user,tag=eclipse_used] if score @s mr_ability_eclipse_cd matches ..0 run function mr_b:ability/shield/eclipse/eclipse_give
execute if entity @s[tag=eclipse_user,tag=eclipse_used] if score @s mr_ability_eclipse_cd matches 1.. run scoreboard players remove @s mr_ability_eclipse_cd 1
execute if entity @s[tag=eclipse_user,tag=eclipse_used,tag=!eclipse_effect_used] if score @s mr_ability_eclipse_wind_up matches ..0 run function mr_b:ability/shield/eclipse/eclipse_effect
execute if entity @s[tag=eclipse_user,tag=eclipse_used,tag=!eclipse_effect_used] if score @s mr_ability_eclipse_wind_up matches 1.. run scoreboard players remove @s mr_ability_eclipse_wind_up 1

#execute if items entity @s weapon.* *[enchantments~[{enchantments:"mr_b:weapon/shield/counterstance/counterstance"}]] if score @s mr_player_shield_use matches 1 run function mr_b:enchant/shield/counterstance/hold

execute if score @s mr_player_shield_hold matches 1.. if score @s mr_player_shield_use matches 0 run scoreboard players reset @s mr_player_shield_hold

execute if entity @s[tag=storm_affected] run scoreboard players remove @s mr_obj_storm_effect 1
execute if entity @s[tag=storm_affected] if score @s mr_obj_storm_effect matches ..1 run tag @s remove storm_affected


execute if predicate mr_b:armor_check run title @s actionbar {text:"-- REPAIR ARMOR NOW!! --",bold:true,color:"red"}

execute if entity @e[name=player_spawn,tag=!obj_extract,type=marker] run clear @s *[custom_data~{extract_item:true}]
execute if entity @s[tag=deposit_cd] run scoreboard players remove @s mr_obj_extract_deposit 1
execute if entity @s[tag=deposit_cd] if score @s mr_obj_extract_deposit matches ..0 run tag @s remove deposit_cd


# mid air jump check
execute if predicate mr_b:player/movement/jump run scoreboard players add @s mr_player_jump_hold 1
execute unless predicate mr_b:player/movement/jump run scoreboard players set @s mr_player_jump_hold 0
execute if predicate mr_b:on_ground run scoreboard players set @s mr_player_jump_check 0
execute if score @s mr_player_jump_check matches 1 unless score @s mr_player_jump_hold matches 2.. if predicate mr_b:player/movement/jump run function mr_b:enchant/armor/boots/mid_air_check_jump
execute if score @s mr_player_jump_check matches 0 unless predicate mr_b:on_ground run scoreboard players set @s mr_player_jump_check 1


# Shop buttons are processed only by the cursor-based player_input handler.
# Do not clear inventory buttons here: that can consume an unprocessed click.

execute if items entity @s player.cursor *[minecraft:custom_data~{shop_item:1b}] at @s run function mr_b:ui/shop/player_input
execute at @s run function mr_b:ui/lobby/player_tick

scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3

execute if items entity @s weapon.* minecraft:written_book[use_cooldown={seconds:1,cooldown_group:nondroppable}] unless entity @e[tag=menu_cart,predicate=mr_b:find/match_id,distance=0..,type=minecraft:chest_minecart] at @s run function mr_b:ui/shop/summon

execute unless items entity @s weapon.* minecraft:written_book[use_cooldown={seconds:1,cooldown_group:nondroppable}] run kill @e[tag=menu_cart,predicate=mr_b:find/match_id,type=minecraft:chest_minecart]



execute if score @s mr_custom_weapon_headhunter_ammo matches ..7 if items entity @s weapon.mainhand *[custom_data~{weapon:headhunter}] if predicate mr_b:wind_bolt run scoreboard players add @s mr_custom_weapon_headhunter_reload_time 1
execute if score @s mr_custom_weapon_headhunter_reload_time matches 1.. if items entity @s weapon.mainhand *[custom_data~{weapon:headhunter}] unless predicate mr_b:wind_bolt run scoreboard players reset @s mr_custom_weapon_headhunter_reload_time
execute if score @s mr_custom_weapon_headhunter_reload_time matches 1.. unless items entity @s weapon.mainhand *[custom_data~{weapon:headhunter}] run scoreboard players reset @s mr_custom_weapon_headhunter_reload_time
execute if score @s mr_custom_weapon_headhunter_reload_time matches 20 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 1
execute if score @s mr_custom_weapon_headhunter_reload_time matches 40 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 1.5
execute if score @s mr_custom_weapon_headhunter_reload_time matches 60 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 2
execute if score @s mr_custom_weapon_headhunter_reload_time matches 60.. run scoreboard players set @s mr_custom_weapon_headhunter_ammo 8
execute if score @s mr_custom_weapon_headhunter_reload_time matches 60.. run scoreboard players reset @s mr_custom_weapon_headhunter_reload_time

execute if score @s mr_custom_weapon_headhunter_shot_delay matches 1.. run scoreboard players remove @s mr_custom_weapon_headhunter_shot_delay 1
execute if items entity @s weapon.mainhand *[custom_data~{weapon:headhunter}] run title @s actionbar [{text:"[ ",color:"gray"},{score:{name:"@s",objective:"mr_custom_weapon_headhunter_ammo"},color:"gold"},{text:" / 8 ]",color:"gray"}]

execute if score @s mr_custom_weapon_headhunter_shot_delay matches ..0 if score @s mr_custom_weapon_headhunter_ammo matches 1.. if items entity @s weapon.mainhand *[custom_data~{weapon:headhunter}] run item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"minecraft:charged_projectiles":[{"id":"minecraft:arrow","count":1}]}}

execute if score @s mr_ability_rendezvous_delay matches 1.. run scoreboard players remove @s mr_ability_rendezvous_delay 1
execute if score @s mr_ability_rendezvous_cd matches 1.. run scoreboard players remove @s mr_ability_rendezvous_cd 1
execute if score @s mr_ability_rendezvous_cd matches 1 run function mr_b:ability/spear/rendezvous/refresh
execute if score @s mr_ability_rendezvous_wind_up matches 1.. run scoreboard players remove @s mr_ability_rendezvous_wind_up 1
execute if score @s mr_ability_rendezvous_wind_up matches ..0 run function mr_b:ability/spear/rendezvous/switch

execute if score @s mr_ability_rendezvous_cd matches ..0 if entity @n[tag=anchor_tp,distance=5.1..,predicate=mr_b:find/match_id] run posteffect remove @s mr_b:skill/golden_edge
execute if score @s mr_ability_rendezvous_cd matches ..0 if entity @n[tag=anchor_tp,distance=..5,predicate=mr_b:find/match_id] run posteffect add @s mr_b:skill/golden_edge
execute if score @s mr_ability_rendezvous_cd matches ..0 unless entity @n[tag=anchor_tp,predicate=mr_b:find/match_id] run posteffect remove @s mr_b:skill/golden_edge
execute if score @s mr_ability_rendezvous_cd matches 1.. run posteffect remove @s mr_b:skill/golden_edge


execute if entity @e[tag=anchor_body,predicate=mr_b:find/match_id] as @e[tag=anchor_body,predicate=mr_b:find/match_id] at @s run function mr_b:ability/spear/rendezvous/tick

execute if entity @s[tag=anchor_1_online,tag=anchor_2_online] if score @s mr_ability_rendezvous_cd matches ..0 run function mr_b:ability/spear/rendezvous/range


# ------------------------------------------------------- [ GAMEPLAY MODIFIERS ] -------------------------------------------------------

# Player-owned modifier ticks belong here.
execute if entity @s[tag=party_alive] if data storage mr_b:main gamestate.run_ongoing if entity @e[name=player_spawn,type=marker,tag=poop_enabled] run function mr_b:mechanics/modifiers/poop/tick
execute unless data storage mr_b:main gamestate.run_ongoing run scoreboard players set @s mr_mod_poop_pressure 0
execute if data storage mr_b:main gamestate.run_ongoing unless entity @e[name=player_spawn,type=marker,tag=poop_enabled] run scoreboard players set @s mr_mod_poop_pressure 0
execute unless data storage mr_b:main gamestate.run_ongoing run scoreboard players set @s mr_mod_poop_timer 0
execute if data storage mr_b:main gamestate.run_ongoing unless entity @e[name=player_spawn,type=marker,tag=poop_enabled] run scoreboard players set @s mr_mod_poop_timer 0

execute if entity @s[tag=party_alive] if data storage mr_b:main gamestate.run_ongoing if entity @e[name=player_spawn,type=marker,tag=vape_enabled] run function mr_b:mechanics/modifiers/vape/tick

# Remove Oxygen state if the modifier is disabled or the run has ended.
execute if entity @s[tag=mr_vape_active] unless entity @e[name=player_spawn,type=marker,tag=vape_enabled] run function mr_b:mechanics/modifiers/vape/cleanup
