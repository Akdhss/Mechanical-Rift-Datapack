# Runs as the player when a lobby button is on their cursor.
# Every button is matched by its btn id and does one hard-coded thing.

playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.2
scoreboard players operation #me lobby_id = @s lobby_id

# --- navigation (1 home, 2 main settings, 3 party, 4 run settings, 5 maps, 6 risks, 7 relics) ---
execute if items entity @s player.cursor *[custom_data~{btn:"go_home"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 1
execute if items entity @s player.cursor *[custom_data~{btn:"go_main_settings"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 2
execute if items entity @s player.cursor *[custom_data~{btn:"go_party"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 3
execute if items entity @s player.cursor *[custom_data~{btn:"go_run_settings"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 4
execute if items entity @s player.cursor *[custom_data~{btn:"go_maps"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 5
execute if items entity @s player.cursor *[custom_data~{btn:"go_modifiers"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 6
execute if items entity @s player.cursor *[custom_data~{btn:"go_relics"}] as @e[tag=lobby_cart,distance=0..,type=minecraft:chest_minecart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 7
execute if items entity @s player.cursor *[custom_data~{btn:"go_risks"}] run execute as @e[type=minecraft:chest_minecart,tag=lobby_cart] if score @s lobby_id = #me lobby_id run scoreboard players set @s lobby_page 6

# --- home ---
execute if items entity @s player.cursor *[custom_data~{btn:"ready"}] run function mr_b:mechanics/ready_state
execute if items entity @s player.cursor *[custom_data~{btn:"start_game"}] run function mr_b:mechanics/start_game
execute if items entity @s player.cursor *[custom_data~{btn:"guild_shop"}] run function mr_b:ui/lobby/action/guild_shop
execute if items entity @s player.cursor *[custom_data~{btn:"tp_lobby"}] run function mr_b:ui/lobby/action/tp_lobby
execute if items entity @s player.cursor *[custom_data~{btn:"tp_run"}] run function mr_b:ui/lobby/action/tp_run

# --- main settings ---
execute if items entity @s player.cursor *[custom_data~{btn:"difficulty"}] as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/difficulty_up
execute if items entity @s player.cursor *[custom_data~{btn:"dlc"}] as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/game_dlc
execute if items entity @s player.cursor *[custom_data~{btn:"endless"}] as @e[name=player_spawn,type=marker,limit=1] run function mr_b:mechanics/endless_toggle

# --- party settings ---
execute if items entity @s player.cursor *[custom_data~{btn:"invite"}] run function mr_b:ui/lobby/action/invite
execute if items entity @s player.cursor *[custom_data~{btn:"kick"}] run function mr_b:ui/lobby/action/kick
execute if items entity @s player.cursor *[custom_data~{btn:"party_list"}] run function mr_b:ui/lobby/action/party/list
execute if items entity @s player.cursor *[custom_data~{btn:"leave_party"}] run function mr_b:ui/lobby/action/leave_party

# --- run / modifier settings ---

# --- map select (origin world only; same functions the old map menu called) ---
execute if items entity @s player.cursor *[custom_data~{btn:"map_aztec"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/aztec
execute if items entity @s player.cursor *[custom_data~{btn:"map_terror"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/terror
execute if items entity @s player.cursor *[custom_data~{btn:"map_skyline"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/skyline
execute if items entity @s player.cursor *[custom_data~{btn:"map_shrine"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/shrine
execute if items entity @s player.cursor *[custom_data~{btn:"map_fiesta"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/fiesta
execute if items entity @s player.cursor *[custom_data~{btn:"map_warehouse"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/warehouse
execute if items entity @s player.cursor *[custom_data~{btn:"map_trench"}] if score .origin world_origin_exclusive matches 1 run function mr_b:ui/lobby/action/map_origin_world_exclusive/trench


execute if items entity @s player.cursor *[custom_data~{btn:"risk_1"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_1
execute if items entity @s player.cursor *[custom_data~{btn:"risk_2"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_2
execute if items entity @s player.cursor *[custom_data~{btn:"risk_3"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_3
execute if items entity @s player.cursor *[custom_data~{btn:"risk_4"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_4
execute if items entity @s player.cursor *[custom_data~{btn:"risk_5"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_5
execute if items entity @s player.cursor *[custom_data~{btn:"risk_6"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_6
execute if items entity @s player.cursor *[custom_data~{btn:"risk_7"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_7
execute if items entity @s player.cursor *[custom_data~{btn:"risk_8"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_8
execute if items entity @s player.cursor *[custom_data~{btn:"risk_9"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_9
execute if items entity @s player.cursor *[custom_data~{btn:"risk_10"}] as @e[name=player_spawn,limit=1,distance=0..,type=marker] run function mr_b:ui/lobby/action/risk_tags/risk_10

# --- Relic Shop (lobby-only page) ---
execute if items entity @s player.cursor *[custom_data~{btn:"relic_hp"}] run function mr_b:mechanics/relic/purchase_hp
execute if items entity @s player.cursor *[custom_data~{btn:"relic_mvspd"}] run function mr_b:mechanics/relic/purchase_mvspd
execute if items entity @s player.cursor *[custom_data~{btn:"relic_damage"}] run function mr_b:mechanics/relic/purchase_damage
execute if items entity @s player.cursor *[custom_data~{btn:"relic_money"}] run function mr_b:mechanics/relic/purchase_money
execute if items entity @s player.cursor *[custom_data~{btn:"relic_threat"}] run function mr_b:mechanics/relic/purchase_threat
execute if items entity @s player.cursor *[custom_data~{btn:"relic_unstoppable"}] run function mr_b:mechanics/relic/purchase_unstoppable
execute if items entity @s player.cursor *[custom_data~{btn:"relic_quickcycle"}] run function mr_b:mechanics/relic/purchase_quickcycle
execute if items entity @s player.cursor *[custom_data~{btn:"sell_all_relics"}] run function mr_b:mechanics/relic/sell_all

# --- always: take the button off the cursor and redraw the chest ---
item replace entity @s player.cursor with minecraft:air
execute as @a[team=rift_party] run function mr_b:ui/lobby/render

