# Runs as the player who starts the kick vote.
function mr_b:ui/lobby/action/party/kick
execute as @e[type=minecraft:chest_minecart,tag=lobby_cart] if score @s lobby_id = #me lobby_id at @s run function mr_b:ui/lobby/cart_remove
