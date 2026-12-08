# Runs as the player. Redraws this player's chest.
scoreboard players operation #me lobby_id = @s lobby_id
scoreboard players operation #relic_points mr_relic_points = @s mr_relic_points
scoreboard players operation #relic_hp mr_relic_hp = @s mr_relic_hp
scoreboard players operation #relic_mvspd mr_relic_mvspd = @s mr_relic_mvspd
scoreboard players operation #relic_damage mr_relic_damage = @s mr_relic_damage
scoreboard players operation #relic_money mr_relic_money = @s mr_relic_money

# copy the player-specific state the pages need
scoreboard players set #ready lobby_tmp 0
execute if score @s ready_state matches 1 run scoreboard players set #ready lobby_tmp 1

execute as @e[type=minecraft:chest_minecart,tag=lobby_cart] if score @s lobby_id = #me lobby_id run function mr_b:ui/lobby/draw
