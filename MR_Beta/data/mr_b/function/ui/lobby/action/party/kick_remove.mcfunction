# Runs as the player being removed.
tag @s remove party_alive
tag @s remove party_dead
tag @s remove party_kick_target
scoreboard players reset @s mr_player_lobby_menu_toggle
scoreboard players reset @s mr_shop_player_currency
scoreboard players reset @s mr_shop_player_currency_check
scoreboard players reset @s player_death
scoreboard players reset @s ready_state
team leave @s
function mr_b:ui/lobby/remove
