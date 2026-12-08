# Do nothing when no relic tiers are owned.
execute unless score @s mr_relic_hp matches 1.. unless score @s mr_relic_mvspd matches 1.. unless score @s mr_relic_damage matches 1.. unless score @s mr_relic_money matches 1.. unless score @s mr_relic_threat matches 1.. unless score @s mr_relic_unstoppable matches 1.. unless score @s mr_relic_quickcycle matches 1.. run return 0
scoreboard players operation @s mr_relic_points = @e[name=player_spawn,type=marker,limit=1] mr_risk_score
scoreboard players operation @s mr_relic_rev_saved = @e[name=player_spawn,type=marker,limit=1] mr_relic_rev

scoreboard players set @s mr_relic_hp 0
scoreboard players set @s mr_relic_mvspd 0
scoreboard players set @s mr_relic_damage 0
scoreboard players set @s mr_relic_money 0
scoreboard players set @s mr_relic_quickcycle 0
scoreboard players set @s mr_relic_threat 0
scoreboard players set @s mr_relic_unstoppable 0
title @s actionbar [{text:"Relics refunded",color:"gold",bold:true},{text:"  •  Points restored",color:"gray"}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.8 1.2
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.3
function mr_b:mechanics/relic/clear
tag @s remove mr_relic_unstoppable_seen
