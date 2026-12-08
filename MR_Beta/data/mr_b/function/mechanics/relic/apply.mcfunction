# Apply saved stat relics at the start of each run.
function mr_b:mechanics/relic/clear

# Additional Max HP: +2 health points (one heart) per tier.
execute if score @s mr_relic_hp matches 1 run attribute @s minecraft:max_health modifier add mr_b:relic_max_health 2 add_value
execute if score @s mr_relic_hp matches 2 run attribute @s minecraft:max_health modifier add mr_b:relic_max_health 4 add_value
execute if score @s mr_relic_hp matches 3 run attribute @s minecraft:max_health modifier add mr_b:relic_max_health 6 add_value

# Additional MVSPD: +10% of base movement speed per tier.
execute if score @s mr_relic_mvspd matches 1 run attribute @s minecraft:movement_speed modifier add mr_b:relic_mvspd 0.1 add_multiplied_base
execute if score @s mr_relic_mvspd matches 2 run attribute @s minecraft:movement_speed modifier add mr_b:relic_mvspd 0.2 add_multiplied_base
execute if score @s mr_relic_mvspd matches 3 run attribute @s minecraft:movement_speed modifier add mr_b:relic_mvspd 0.3 add_multiplied_base

# Additional Attack Damage: +10% of base attack damage per tier.
execute if score @s mr_relic_damage matches 1 run attribute @s minecraft:attack_damage modifier add mr_b:relic_damage 0.1 add_multiplied_base
execute if score @s mr_relic_damage matches 2 run attribute @s minecraft:attack_damage modifier add mr_b:relic_damage 0.2 add_multiplied_base
execute if score @s mr_relic_damage matches 3 run attribute @s minecraft:attack_damage modifier add mr_b:relic_damage 0.3 add_multiplied_base

# Additional Starting Money: +150 Nitronic per tier.
execute if score @s mr_relic_money matches 1 run scoreboard players add @s mr_shop_player_currency 150
execute if score @s mr_relic_money matches 2 run scoreboard players add @s mr_shop_player_currency 300
execute if score @s mr_relic_money matches 3 run scoreboard players add @s mr_shop_player_currency 450

scoreboard players set @s mr_relic_unstoppable_cd 0
scoreboard players set @s mr_relic_threat_timer 0
scoreboard players set @s mr_relic_quickcycle_progress 0
tag @s add mr_relic_applied
