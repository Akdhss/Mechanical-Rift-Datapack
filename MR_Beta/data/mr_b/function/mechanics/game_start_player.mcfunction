

effect give @s saturation 2 255 true
effect give @s instant_health 1000 255 true

function mr_b:effect/cleanse/cleanse_effect

tag @s add party_alive
tag @s add party_healthy


clear @s
gamemode adventure
function mr_b:shop/sell_check
function mr_b:mechanics/relic/apply
effect give @s instant_health 1 255 true
effect clear @s absorption
clear @s written_book[rarity="epic"]
scoreboard players set @s ready_state 0
scoreboard players reset @s mr_player_count_kill
scoreboard players reset @s mr_player_count_damage_dealt_melee
scoreboard players reset @s mr_player_count_damage_taken
scoreboard players reset @s mr_player_count_deaths


execute at @s run function mr_b:general/camera_cutscene/spawn_check

# Reset player-owned gameplay modifier values for this run.
scoreboard players set @s mr_mod_poop_pressure 0
scoreboard players set @s mr_mod_poop_timer 0
scoreboard players set @s mr_mod_poop_warning 0

execute if entity @e[name=player_spawn,type=marker,tag=vape_enabled] run function mr_b:mechanics/modifiers/vape/start
