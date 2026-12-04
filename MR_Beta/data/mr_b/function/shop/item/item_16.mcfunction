title @s actionbar {text:"-- You have bought Headhunter --",bold:true,color:"gold"}
scoreboard players remove @s mr_shop_player_currency 150
tag @s add has_headhunter
function mr_b:custom_weapon/headhunter/give
scoreboard players set @s mr_custom_weapon_headhunter_ammo 8
scoreboard players reset @s mr_shop_item
