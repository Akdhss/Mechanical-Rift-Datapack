# This only activates on world start or when the datapack is loaded'
tellraw @a [""]
tellraw @a ["",{text:" ",color:"white"},{text:"Mechanical Rift: BETA Datapack",color:"white",underlined:true},{text:" by ",color:"white"},{text:"Akdhss ",bold:true,color:"blue"},{text:"& ",color:"white"},{text:"Dawnsire ",bold:true,color:"gold"},{text:"has been loaded!",color:"white"}]
tellraw @a [""]

function mr_b:shop/registry/init
function mr_b:ui/lobby/init

scoreboard objectives add shop_page dummy
scoreboard objectives add shop_page_extra dummy
scoreboard objectives add shop_id dummy
scoreboard players set @e[type=minecraft:chest_minecart,tag=menu_cart] shop_page 1






scoreboard objectives add mr_temp dummy
scoreboard objectives add temp dummy

scoreboard objectives add uuid0 dummy
scoreboard objectives add uuid1 dummy
scoreboard objectives add uuid2 dummy
scoreboard objectives add uuid3 dummy

scoreboard objectives add camera_time dummy
scoreboard objectives add cam_x dummy
scoreboard objectives add cam_y dummy
scoreboard objectives add cam_z dummy

scoreboard objectives add global_range dummy
scoreboard objectives add global_ray dummy
scoreboard players set .16 global_ray 16
scoreboard objectives add global_random dummy
scoreboard objectives add global_variable dummy

scoreboard objectives add mr_generic_x1 dummy
scoreboard objectives add mr_generic_y1 dummy
scoreboard objectives add mr_generic_z1 dummy

scoreboard objectives add mr_generic_x2 dummy
scoreboard objectives add mr_generic_y2 dummy
scoreboard objectives add mr_generic_z2 dummy

scoreboard objectives add math dummy

team add rift_party
team add rift_enemy
team modify rift_party color green
team modify rift_enemy color dark_red
team modify rift_party friendlyFire false
team modify rift_enemy friendlyFire false
team modify rift_party seeFriendlyInvisibles true
team modify rift_party collisionRule pushOtherTeams
team modify rift_enemy collisionRule pushOtherTeams

scoreboard objectives add blade_call_y1 dummy
scoreboard objectives add blade_call_y2 dummy
scoreboard objectives add blade_call_time dummy

scoreboard objectives add mr_player_hp health
scoreboard objectives add mr_player_bow_charge dummy
scoreboard objectives add mr_player_bow_launch minecraft.used:bow
scoreboard objectives add mr_player_shield_use dummy
scoreboard objectives add mr_player_shield_hold dummy
scoreboard objectives add mr_player_lobby_menu_toggle dummy
scoreboard objectives add mr_player_lobby_menu_check dummy
scoreboard objectives add mr_player_party_menu_toggle dummy
scoreboard objectives add mr_player_setting_menu_toggle dummy
scoreboard objectives add mr_player_misc_menu_toggle dummy
scoreboard objectives add mr_player_tp_menu_toggle dummy
scoreboard objectives add mr_player_map_menu_toggle dummy

scoreboard objectives add mr_player_misc_setting_1 dummy
scoreboard objectives add mr_player_misc_setting_2 dummy
scoreboard objectives add mr_player_misc_setting_3 dummy
scoreboard objectives add mr_player_misc_setting_4 dummy
scoreboard objectives add mr_player_misc_setting_5 dummy
scoreboard objectives add mr_player_misc_setting_6 dummy
scoreboard objectives add mr_player_misc_setting_7 dummy
scoreboard objectives add mr_player_misc_setting_8 dummy
scoreboard objectives add mr_player_misc_setting_9 dummy
scoreboard objectives add mr_player_misc_setting_10 dummy
scoreboard objectives add mr_risk_score dummy
scoreboard objectives add mr_risk_math dummy

# Relic Shop: individual, persistent player purchases and point balances.
scoreboard objectives add mr_relic_points dummy
scoreboard objectives add mr_relic_hp dummy
scoreboard objectives add mr_relic_mvspd dummy
scoreboard objectives add mr_relic_damage dummy
scoreboard objectives add mr_relic_money dummy
scoreboard objectives add mr_relic_threat dummy
scoreboard objectives add mr_relic_unstoppable dummy
scoreboard objectives add mr_relic_quickcycle dummy
scoreboard objectives add mr_relic_unstoppable_cd dummy
scoreboard objectives add mr_relic_threat_timer dummy
scoreboard objectives add mr_relic_quickcycle_progress dummy
scoreboard objectives add mr_relic_rev dummy
scoreboard objectives add mr_relic_rev_saved dummy
scoreboard objectives add mr_obj_extract_goal dummy
scoreboard players set #100 mr_risk_math 100
scoreboard players set #85 mr_risk_math 85
scoreboard players set #70 mr_risk_math 70
scoreboard players set #55 mr_risk_math 55

# Gameplay modifier runtime
scoreboard objectives add mr_mod_random dummy
scoreboard objectives add mr_mod_boogie_timer dummy
scoreboard objectives add mr_mod_poop_pressure dummy
scoreboard objectives add mr_mod_poop_timer dummy
scoreboard objectives add mr_mod_poop_warning dummy
scoreboard objectives add mr_mod_vape_timer dummy
scoreboard objectives add mr_mod_vape_display dummy
scoreboard objectives add mr_player_misc_setting_enabled dummy

scoreboard objectives add mr_player_invite_queue dummy
scoreboard objectives add mr_player_invite_id trigger
scoreboard objectives add mr_player_invite_expire trigger

scoreboard objectives add mr_player_inv_check_shield dummy
scoreboard objectives add mr_player_inv_check_sword dummy
scoreboard objectives add mr_player_inv_check_spear dummy
scoreboard objectives add mr_player_inv_check_axe dummy
scoreboard objectives add mr_player_inv_check_bow dummy
scoreboard objectives add mr_player_inv_check_crossbow dummy
scoreboard objectives add mr_player_inv_check_head dummy
scoreboard objectives add mr_player_inv_check_body dummy
scoreboard objectives add mr_player_inv_check_legs dummy
scoreboard objectives add mr_player_inv_check_feet dummy
scoreboard objectives add mr_player_enchant_time dummy

scoreboard objectives add mr_team_max dummy
scoreboard objectives add mr_team_current dummy

scoreboard objectives add ready_state dummy
scoreboard objectives add mr_party_autostart dummy
scoreboard objectives add mr_prep_vote_state dummy
scoreboard objectives add mr_prep_vote_count dummy
scoreboard objectives add mr_prep_start_vote trigger
scoreboard players set #party_autostart mr_party_autostart -1
scoreboard players set #party_autostart_twenty mr_party_autostart 20
scoreboard players set #party_autostart_seconds mr_party_autostart 0
scoreboard players set #prep_vote_yes mr_prep_vote_count 0
scoreboard players set #prep_vote_total mr_prep_vote_count 0
scoreboard players set #prep_vote_needed mr_prep_vote_count 0
scoreboard players set #prep_vote_two mr_prep_vote_count 2

scoreboard objectives add mr_difficulty dummy
scoreboard objectives add player_death deathCount

scoreboard objectives add mr_enemy_aggro_time dummy
scoreboard objectives add mr_enemy_credit_drop teamkill.dark_red
scoreboard objectives add mr_wave dummy
scoreboard objectives add mr_wave_dlc dummy
scoreboard objectives add mr_wave_delay dummy
scoreboard objectives add mr_wave_delay_display dummy
scoreboard objectives add mr_wave_enemy dummy
scoreboard objectives add mr_wave_count dummy
scoreboard objectives add mr_enemy_count dummy
scoreboard objectives add mr_enemy_dlc_var dummy
scoreboard objectives add mr_enemy_spawn dummy
scoreboard objectives add mr_enemy_late_ping dummy
scoreboard objectives add mr_wave_enemy_random dummy
scoreboard objectives add mr_wave_loc_random dummy
scoreboard objectives add mr_enemy_special_limit dummy
scoreboard objectives add mr_enemy_scale_party dummy
scoreboard objectives add mr_enemy_endless_time dummy
scoreboard objectives add mr_enemy_death_check dummy
scoreboard objectives add mr_enemy_silence_spawn_random dummy
scoreboard objectives add mr_enemy_silence_spawn_random_value dummy


scoreboard objectives add mr_special_enemy_deadshot_snipe dummy
scoreboard objectives add mr_special_enemy_deadshot_snipe_pulse dummy
scoreboard objectives add mr_special_enemy_mirror_link dummy
scoreboard objectives add mr_special_enemy_sentinel_charge dummy
scoreboard objectives add mr_special_enemy_sentinel_wind dummy
scoreboard objectives add mr_special_enemy_spearman_charge dummy
scoreboard objectives add mr_special_enemy_spearman_charge_random dummy

scoreboard objectives add mr_player_count_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_player_count_damage_taken minecraft.custom:minecraft.damage_taken
scoreboard objectives add mr_player_count_damage_dealt_melee minecraft.custom:minecraft.damage_dealt
scoreboard objectives add mr_player_count_deaths deathCount
scoreboard objectives add mr_player_count dummy
scoreboard objectives add mr_player_right_click_impulse dummy
scoreboard objectives add mr_player_scope_toggle dummy
scoreboard objectives add mr_player_jump_check dummy
scoreboard objectives add mr_player_jump_hold dummy

scoreboard objectives add mr_dlc_traitor_chance dummy


scoreboard objectives add mr_event_random dummy
scoreboard objectives add mr_event_dlc_random dummy
scoreboard objectives add mr_event_chance dummy
scoreboard objectives add mr_event_time dummy
scoreboard objectives add mr_event_meteor_dur dummy
scoreboard objectives add mr_event_meteor_freq dummy
scoreboard objectives add mr_event_hemo_time dummy

scoreboard objectives add mr_obj_random dummy
scoreboard objectives add mr_obj_endless dummy
scoreboard objectives add mr_obj_count dummy
scoreboard objectives add mr_obj_storm_duration dummy
scoreboard objectives add mr_obj_storm_effect dummy
scoreboard objectives add mr_obj_storm_random dummy
scoreboard objectives add mr_obj_extract_spawn dummy
scoreboard objectives add mr_obj_extract_deposit dummy
scoreboard objectives add mr_obj_extract_spawn_random dummy
scoreboard objectives add mr_obj_extract_spawn_random_value dummy
scoreboard objectives add mr_obj_extract_resource dummy

scoreboard objectives add mr_boss_max_hp dummy
scoreboard objectives add mr_boss_hp dummy
scoreboard objectives add mr_boss_thresh dummy
scoreboard objectives add mr_boss_const dummy
scoreboard players set .shop mr_boss_const 2
scoreboard players set .interval mr_boss_const 5
scoreboard players set .boss_dual_wave mr_boss_const 15
scoreboard objectives add mr_endless_mode dummy
scoreboard objectives add mr_wave_cap dummy
scoreboard objectives add mr_event_threshold dummy
scoreboard objectives add mr_boss_id dummy
scoreboard objectives add mr_boss_tmp dummy
scoreboard objectives add mr_scale_tmp dummy

scoreboard objectives add mr_captain_cry_cd dummy
scoreboard objectives add mr_captain_hp dummy

scoreboard objectives add mr_fallen_skill_cd dummy
scoreboard objectives add mr_fallen_skill_random dummy
scoreboard objectives add mr_fallen_skill_wind dummy
scoreboard objectives add mr_fallen_hp dummy
scoreboard objectives add mr_fallen_tp_range dummy
scoreboard objectives add mr_fallen_dodge_cd dummy
scoreboard objectives add mr_fallen_dodge_side dummy
scoreboard objectives add mr_fallen_collapse_cd dummy
scoreboard objectives add mr_fallen_flying_slash_link dummy

scoreboard objectives add mr_shop_player_currency dummy
scoreboard objectives add mr_shop_player_currency_base dummy
scoreboard objectives add mr_shop_player_currency_kill dummy
scoreboard objectives add mr_shop_player_currency_bonus dummy
scoreboard objectives add mr_shop_player_currency_diff dummy
scoreboard objectives add mr_shop_player_currency_obj dummy
scoreboard objectives modify mr_shop_player_currency displayname "Player Nitronic"
scoreboard objectives add mr_shop_player_currency_check dummy
scoreboard objectives add mr_shop_currency_check dummy
scoreboard objectives add mr_shop_currency_constant dummy
scoreboard players set .shop mr_shop_currency_constant -1

scoreboard objectives add mr_shop_item dummy
scoreboard objectives add mr_shop_ability dummy
scoreboard objectives add mr_shop_enchant dummy
scoreboard objectives add mr_shop_item_set dummy
scoreboard objectives add mr_shop_item_price dummy
scoreboard objectives add mr_shop_book_index trigger
scoreboard players enable .shop mr_shop_book_index
execute as .shop run trigger mr_shop_book_index set 0

scoreboard objectives add mr_armor_upgrade_cooldown dummy

scoreboard objectives add mr_enchant_mary_time dummy
scoreboard objectives add mr_enchant_joust dummy
scoreboard objectives add mr_enchant_alacrity_count dummy
scoreboard objectives add mr_enchant_alacrity_cd dummy
scoreboard objectives add mr_enchant_wind_bolt_count dummy
scoreboard objectives add mr_enchant_wind_bolt_cd dummy
scoreboard objectives add mr_enchant_wind_bolt_wind dummy
scoreboard objectives add mr_enchant_blade_call_count dummy
scoreboard objectives add mr_enchant_blade_call_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_enchant_blade_call_kill_ult minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_enchant_lily_time dummy
scoreboard objectives add mr_enchant_lily_time_display dummy
scoreboard objectives add mr_enchant_lily_hp dummy
scoreboard objectives add mr_enchant_debil_time dummy
scoreboard objectives add mr_enchant_aether_time dummy
scoreboard objectives add mr_enchant_coal_cd dummy
scoreboard objectives add mr_enchant_ratio_time dummy
scoreboard objectives add mr_enchant_overtime_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_enchant_overtime_effect dummy
scoreboard objectives add mr_enchant_radiance_cd dummy
scoreboard objectives add mr_enchant_sonic_time dummy
scoreboard objectives add mr_enchant_determination_time dummy

scoreboard objectives add mr_enchant_shield_shift_cd dummy


scoreboard objectives add mr_domain_wind_up dummy


scoreboard objectives add mr_ability_desc_time dummy
scoreboard objectives add mr_ability_desc_refresh minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_ability_sanc_cd_count dummy
scoreboard objectives add mr_ability_sanc_cd dummy
scoreboard objectives add mr_ability_sanc_cd_ability dummy
scoreboard objectives add mr_ability_sanc_count dummy
scoreboard objectives add mr_ability_sanc_obelisk dummy
scoreboard objectives add mr_ability_guide_cd dummy
scoreboard objectives add mr_ability_guide_dir dummy
scoreboard objectives add mr_ability_guide_cd_recharge dummy
scoreboard objectives add mr_ability_guide_charge dummy
scoreboard objectives add mr_ability_guide_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_ability_castle_time dummy
scoreboard objectives add mr_ability_castle_cd dummy
scoreboard objectives add mr_ability_castle_count dummy
scoreboard objectives add mr_ability_frost_touch_range dummy
scoreboard objectives add mr_ability_frost_touch_cd dummy
scoreboard objectives add mr_ability_frost_touch_cd_refresh dummy
scoreboard objectives add mr_ability_frost_touch_count dummy
scoreboard objectives add mr_ability_hailstorm_duration dummy
scoreboard objectives add mr_ability_hailstorm_apply dummy
scoreboard objectives add mr_ability_hailstorm_cd dummy
scoreboard objectives add mr_ability_whirlwind_cd dummy
scoreboard objectives add mr_ability_whirlwind_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_ability_blunt_cd dummy
scoreboard objectives add mr_ability_blunt_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_ability_double_tap_time dummy
scoreboard objectives add mr_ability_double_tap_duration dummy
scoreboard objectives add mr_ability_double_tap_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_ability_double_tap_kill_cd dummy
scoreboard objectives add mr_ability_double_tap_link dummy
scoreboard objectives add mr_ability_double_tap_limit dummy
scoreboard objectives add mr_ability_double_tap_failsafe dummy
scoreboard objectives add mr_ability_contingency_cd dummy
scoreboard objectives add mr_ability_contingency_duration dummy
scoreboard objectives add mr_ability_steel_garden_cd dummy
scoreboard objectives add mr_ability_null_command_cd dummy
scoreboard objectives add mr_ability_null_command_dr dummy
scoreboard objectives add mr_ability_null_command_pulse dummy
scoreboard objectives add mr_ability_eclipse_wind_up dummy
scoreboard objectives add mr_ability_eclipse_cd dummy
scoreboard objectives add mr_ability_rendezvous_delay dummy
scoreboard objectives add mr_ability_rendezvous_cd dummy
scoreboard objectives add mr_ability_rendezvous_wind_up dummy

scoreboard objectives add mr_throwable_grenade_link dummy
scoreboard objectives add mr_throwable_impact_cd dummy
scoreboard objectives add mr_throwable_molotov_dr dummy
scoreboard objectives add mr_throwable_molotov_tick dummy


scoreboard objectives add mr_custom_weapon_headhunter_ammo dummy
scoreboard objectives add mr_custom_weapon_headhunter_reload_time dummy
scoreboard objectives add mr_custom_weapon_headhunter_shot_delay dummy

# Tour de Force
scoreboard objectives add mr_ability_tdf_kill minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_tdf_kill_check minecraft.custom:minecraft.mob_kills
scoreboard objectives add mr_tdf_ammo dummy
scoreboard objectives add mr_tdf_shot_delay dummy
scoreboard objectives add mr_tdf_scope dummy


scoreboard objectives add mr_trap_arm_time dummy
scoreboard objectives add mr_trap_wind_up dummy
scoreboard objectives add mr_trap_placement_cooldown dummy
scoreboard objectives add mr_ability_trademark_cd dummy
scoreboard objectives add mr_ability_trademark_count dummy
scoreboard objectives add mr_trap_claymore_link dummy


scoreboard objectives add mr_effect_bind_time dummy
scoreboard objectives add mr_effect_cold_time dummy
scoreboard objectives add mr_effect_cold_stack dummy
scoreboard objectives add mr_effect_cold_cd dummy
scoreboard objectives add mr_effect_freeze_link dummy
scoreboard objectives add mr_effect_freeze_kill dummy
scoreboard objectives add mr_effect_shatter_hp_max dummy
scoreboard objectives add mr_effect_shatter_hp_dmg dummy
scoreboard players set .mob mr_effect_shatter_hp_dmg 3
scoreboard players set .boss mr_effect_shatter_hp_dmg 5
scoreboard objectives add mr_effect_silence_time dummy
scoreboard objectives add mr_effect_ratio_time dummy
scoreboard objectives add mr_effect_bleed_time dummy
scoreboard objectives add mr_effect_bleed_freq dummy
scoreboard objectives add mr_effect_bleed_stack dummy
scoreboard players set .bleed mr_effect_shatter_hp_dmg 3
scoreboard objectives add mr_effect_stun_time dummy
scoreboard objectives add mr_effect_disarm_time dummy
scoreboard objectives add mr_effect_afterburn_time dummy
scoreboard objectives add mr_effect_afterburn_stack dummy
scoreboard objectives add mr_effect_afterburn_cd dummy
scoreboard objectives add mr_effect_afterburn_max_health dummy

scoreboard objectives setdisplay list mr_player_hp

scoreboard objectives add mr_enemy_vex_expire dummy

scoreboard objectives add mr_dummy_expire dummy
scoreboard objectives add mr_dummy_timer dummy
scoreboard objectives add mr_dummy_hp_average dummy
scoreboard objectives add mr_dummy_hp_snapshot dummy
scoreboard objectives add mr_dummy_hp_count dummy
scoreboard objectives add mr_dummy_hp_calc dummy
scoreboard objectives add mr_dummy_hp_current dummy
scoreboard objectives add mr_dummy_hit_count dummy



bossbar add silence_effect [{"text":"「 Silence Duration 」","bold":true,"color":"white"}]
bossbar set silence_effect color white

bossbar add cold_effect [{"text":"「 Cold Duration 」","bold":true,"color":"#1ee7ee"}]
bossbar set cold_effect color blue

bossbar add freeze_effect [{"text":"「 Freeze Duration 」","bold":true,"color":"#9df9fc"}]
bossbar set freeze_effect color white

bossbar add bind_effect [{"text":"「 Bind Duration 」","bold":true,"color":"#07a9be"}]
bossbar set bind_effect color blue

bossbar add ratio_effect [{"text":"「 Ratio Duration 」","bold":true,"color":"#e47b02"}]
bossbar set ratio_effect color yellow

bossbar add bleed_effect [{"text":"「 Bleed Duration 」","bold":true,"color":"#a80e0e"}]
bossbar set bleed_effect color red

bossbar add stun_effect [{"text":"「 Stun Duration 」","bold":true,"color":"#d89f01"}]
bossbar set stun_effect color yellow

bossbar add disarm_effect [{"text":"「 Disarm Duration 」","bold":true,"color":"#969696"}]
bossbar set disarm_effect color white

bossbar add afterburn_effect [{"text":"「 Afterburn Duration 」","bold":true,"color":"#d47100"}]
bossbar set afterburn_effect color red

bossbar add riftshift_warning [{"text":"Riftshift Instability","bold":true,"color":"light_purple"}]
bossbar set riftshift_warning color purple
bossbar set riftshift_warning style progress

bossbar add team_status [{"text":" Team Status [ ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_current"}},{"text":" / ","bold":true,"color":"dark_green"},{"score":{"name":"#mr_spawn","objective":"mr_team_max"}},{"text":" ]","bold":true,"color":"dark_green"}]
bossbar set team_status color green

bossbar add wave_progress [{"text":"Wave Progress","bold":true,"color":"dark_red"}]
bossbar set minecraft:wave_progress color red

bossbar add double_tap_time [{"text":"Double Tap","bold":true,"color":"#871ee9"}]
bossbar set minecraft:double_tap_time color purple

bossbar add double_tap_time_active [{"text":"Double Tap","bold":true,"color":"#f154f1"}]
bossbar set minecraft:double_tap_time_active color pink

bossbar add obj_storm [{"text":"Objective [ Storm ]","bold":true,"color":"#001ec7"}]
bossbar set minecraft:obj_storm color blue

bossbar add obj_extract [{"text":"Objective [ Extract ]","bold":true,"color":"#e7c119"}]
bossbar set minecraft:obj_extract color yellow

# ---- bow engine ----
function mr_b:bow/load

# ---- one-time cleanup of the old command-applied Sturdy Body modifiers (now native) ----
execute as @a run attribute @s minecraft:knockback_resistance modifier remove sturdy_body
execute as @a run attribute @s minecraft:explosion_knockback_resistance modifier remove sturdy_body


scoreboard objectives add mr_party_kick_queue dummy
scoreboard objectives add mr_party_kick_target trigger
scoreboard objectives add mr_party_kick_vote trigger
scoreboard objectives add mr_party_kick_voted dummy
scoreboard objectives add mr_party_kick_id dummy
scoreboard objectives add mr_party_kick_count dummy
scoreboard objectives add mr_party_kick_timer dummy
scoreboard objectives add mr_party_kick_check dummy
scoreboard players set #party_kick_active mr_party_kick_count 0
tag @a remove party_kick_target
tag @a remove party_kick_menu

# Nether DLC: Hellfire global cycle (20 ticks = 1 second).
scoreboard objectives add mr_nether_hellfire_cycle dummy
scoreboard objectives add mr_nether_hellfire dummy
scoreboard objectives add mr_nether_magma_growth dummy
scoreboard objectives add mr_cube_size dummy
scoreboard players set #2400 mr_nether_hellfire 2400
bossbar add hellfire {"text":"HELLFIRE — BUILDING","bold":true,"color":"gold"}
bossbar set hellfire color red
bossbar set hellfire style progress
bossbar set hellfire max 1200

# One health bar per boss slot (1-4) plus one ability bar per slot; slots are handed out by boss/slot_alloc.
bossbar add boss_1 {"text":"Boss","bold":true}
bossbar add boss_2 {"text":"Boss","bold":true}
bossbar add boss_3 {"text":"Boss","bold":true}
bossbar add boss_4 {"text":"Boss","bold":true}
bossbar add boss_ab_1 {"text":"Ability","bold":true,"color":"blue"}
bossbar add boss_ab_2 {"text":"Ability","bold":true,"color":"blue"}
bossbar add boss_ab_3 {"text":"Ability","bold":true,"color":"blue"}
bossbar add boss_ab_4 {"text":"Ability","bold":true,"color":"blue"}
function mr_b:boss/bar/clear

function mr_b:enemy_wave/scale/init


# Global state lives on the #mr_spawn fake player (scoreboards persist in the world save) and storage flags.
execute unless data storage mr_b:main gamestate run data modify storage mr_b:main gamestate set value {}
execute unless score #mr_spawn mr_difficulty matches -2147483648..2147483647 run scoreboard players set #mr_spawn mr_difficulty 1
scoreboard players add #mr_spawn mr_player_count 0
scoreboard players add #mr_spawn mr_player_misc_setting_1 0
scoreboard players add #mr_spawn mr_player_misc_setting_2 0
scoreboard players add #mr_spawn mr_player_misc_setting_3 0
scoreboard players add #mr_spawn mr_player_misc_setting_4 0
scoreboard players add #mr_spawn mr_player_misc_setting_5 0
scoreboard players add #mr_spawn mr_player_misc_setting_6 0
scoreboard players add #mr_spawn mr_player_misc_setting_7 0
scoreboard players add #mr_spawn mr_player_misc_setting_8 0
scoreboard players add #mr_spawn mr_player_misc_setting_9 0
scoreboard players add #mr_spawn mr_player_misc_setting_10 0
scoreboard players add #mr_spawn mr_risk_score 0
scoreboard players add #mr_spawn mr_relic_rev 0
scoreboard players add #mr_spawn mr_wave_dlc 0
scoreboard players add #mr_spawn mr_wave_enemy 0
scoreboard players add #mr_spawn mr_wave_delay 0
scoreboard players add #mr_spawn mr_wave_count 0
scoreboard players add #mr_spawn mr_event_time 0
scoreboard players add #mr_spawn mr_event_meteor_dur 0
scoreboard players add #mr_spawn mr_team_current 0
scoreboard players add #mr_spawn mr_team_max 0
scoreboard players add #mr_spawn mr_wave 0
scoreboard players add #mr_spawn mr_enemy_spawn 0
scoreboard players add #mr_spawn mr_enemy_aggro_time 0
scoreboard players add #mr_spawn mr_enemy_endless_time 0
scoreboard players add #mr_spawn mr_enemy_late_ping 0
scoreboard players add #mr_spawn mr_event_chance 0
scoreboard players add #mr_spawn mr_event_hemo_time 0
scoreboard players add #mr_spawn mr_event_meteor_freq 0
scoreboard players add #mr_spawn mr_mod_boogie_timer 0
scoreboard players add #mr_spawn mr_nether_hellfire_cycle 0
scoreboard players add #mr_spawn mr_obj_count 0
scoreboard players add #mr_spawn mr_obj_endless 0
scoreboard players add #mr_spawn mr_enemy_count 0


# Regular countdown timers replacing scheduled functions.
scoreboard objectives add mr_timer dummy

scoreboard players add #mr_spawn mr_endless_mode 0
execute unless score #mr_spawn mr_wave_cap matches 1.. run scoreboard players set #mr_spawn mr_wave_cap 5
execute unless score #mr_spawn mr_event_threshold matches 1.. run scoreboard players set #mr_spawn mr_event_threshold 600
