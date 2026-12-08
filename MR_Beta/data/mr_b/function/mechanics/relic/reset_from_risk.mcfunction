# Called as a party player after Risk Contracts change.
execute unless score @e[name=player_spawn,type=marker,limit=1] mr_relic_rev matches -2147483648..2147483647 run scoreboard players set @e[name=player_spawn,type=marker,limit=1] mr_relic_rev 0
execute unless score @e[name=player_spawn,type=marker,limit=1] mr_risk_score matches -2147483648..2147483647 run scoreboard players set @e[name=player_spawn,type=marker,limit=1] mr_risk_score 0
# All saved purchases are cleared and the player's points are refreshed.
scoreboard players operation @s mr_relic_points = @e[name=player_spawn,type=marker,limit=1] mr_risk_score
scoreboard players operation @s mr_relic_rev_saved = @e[name=player_spawn,type=marker,limit=1] mr_relic_rev
execute if score @s mr_relic_hp matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_mvspd matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_damage matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_money matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_threat matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_unstoppable matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_quickcycle matches 1.. run tag @s add mr_relic_clear_check

execute if entity @s[tag=!mr_relic_clear_check] run return fail

function mr_b:mechanics/relic/clear

scoreboard players set @s mr_relic_hp 0
scoreboard players set @s mr_relic_mvspd 0
scoreboard players set @s mr_relic_damage 0
scoreboard players set @s mr_relic_money 0
scoreboard players set @s mr_relic_threat 0
scoreboard players set @s mr_relic_unstoppable 0
scoreboard players set @s mr_relic_quickcycle 0
scoreboard players set @s mr_relic_unstoppable_cd 0
scoreboard players set @s mr_relic_threat_timer 0
scoreboard players set @s mr_relic_quickcycle_progress 0

scoreboard players operation @s mr_relic_points = @e[name=player_spawn,type=marker,limit=1] mr_risk_score
scoreboard players operation @s mr_relic_rev_saved = @e[name=player_spawn,type=marker,limit=1] mr_relic_rev
tag @s add mr_relic_initialized
title @s actionbar [{text:"Relics reset",color:"gold",bold:true},{text:"  •  Relic Points updated to match Risk Score",color:"gray"}]
tag @s remove mr_relic_unstoppable_seen
