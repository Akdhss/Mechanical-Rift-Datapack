# Runs as player_spawn from marker_tick. Higher contract tiers increase swap frequency.
execute unless entity @e[tag=wave_mob] run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
execute unless entity @e[tag=wave_mob] run return fail
execute unless score #mr_spawn mr_mod_boogie_timer matches 0.. run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
scoreboard players add #mr_spawn mr_mod_boogie_timer 1
execute if score #mr_spawn mr_player_misc_setting_5 matches 1 if score #mr_spawn mr_mod_boogie_timer matches 400.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score #mr_spawn mr_player_misc_setting_5 matches 2 if score #mr_spawn mr_mod_boogie_timer matches 300.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score #mr_spawn mr_player_misc_setting_5 matches 3 if score #mr_spawn mr_mod_boogie_timer matches 200.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score #mr_spawn mr_mod_boogie_timer matches 200.. if score #mr_spawn mr_player_misc_setting_5 matches 3 run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
execute if score #mr_spawn mr_mod_boogie_timer matches 300.. if score #mr_spawn mr_player_misc_setting_5 matches 2 run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
execute if score #mr_spawn mr_mod_boogie_timer matches 400.. if score #mr_spawn mr_player_misc_setting_5 matches 1 run scoreboard players set #mr_spawn mr_mod_boogie_timer 0
