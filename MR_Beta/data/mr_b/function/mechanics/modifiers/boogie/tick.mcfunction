# Runs as player_spawn from marker_tick. Higher contract tiers increase swap frequency.
execute unless score @s mr_mod_boogie_timer matches 0.. run scoreboard players set @s mr_mod_boogie_timer 0
scoreboard players add @s mr_mod_boogie_timer 1
execute if score @s mr_player_misc_setting_5 matches 1 if score @s mr_mod_boogie_timer matches 400.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score @s mr_player_misc_setting_5 matches 2 if score @s mr_mod_boogie_timer matches 300.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score @s mr_player_misc_setting_5 matches 3 if score @s mr_mod_boogie_timer matches 200.. run function mr_b:mechanics/modifiers/boogie/trigger
execute if score @s mr_mod_boogie_timer matches 200.. if score @s mr_player_misc_setting_5 matches 3 run scoreboard players set @s mr_mod_boogie_timer 0
execute if score @s mr_mod_boogie_timer matches 300.. if score @s mr_player_misc_setting_5 matches 2 run scoreboard players set @s mr_mod_boogie_timer 0
execute if score @s mr_mod_boogie_timer matches 400.. if score @s mr_player_misc_setting_5 matches 1 run scoreboard players set @s mr_mod_boogie_timer 0
