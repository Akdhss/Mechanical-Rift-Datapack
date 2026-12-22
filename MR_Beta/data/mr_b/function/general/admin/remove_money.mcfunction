execute unless score @s mr_shop_player_currency matches -2147483648..2147483647 run scoreboard players set @s mr_shop_player_currency 0
$scoreboard players remove @s mr_shop_player_currency $(amount)
execute if score @s mr_shop_player_currency matches ..-1 run scoreboard players set @s mr_shop_player_currency 0

#function mr_b:general/admin/remove_money {amount:500}