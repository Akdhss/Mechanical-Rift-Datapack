# Right-click cycles: 0 (no zoom) -> 1 (zoom + slow) -> 2 (max zoom + immobilized) -> 0
# Same hold-debounce as Headhunter: only a fresh press advances the stage.
execute unless score @s mr_player_right_click_impulse matches 1.. run scoreboard players add @s mr_tdf_scope 1
execute if score @s mr_tdf_scope matches 3.. run scoreboard players set @s mr_tdf_scope 0
execute unless score @s mr_player_right_click_impulse matches 1.. run function mr_b:ability/crossbow/tour_de_force/scope/apply

advancement revoke @s only mr_b:player_generic/right_click
advancement revoke @s only mr_b:player_generic/right_click_impulse
scoreboard players set @s mr_player_right_click_impulse 2
