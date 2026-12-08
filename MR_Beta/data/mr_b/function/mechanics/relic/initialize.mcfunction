# Initialize the marker's revision if this is a fresh world, then initialize player state.
execute unless score @e[name=player_spawn,type=marker,limit=1] mr_relic_rev matches -2147483648..2147483647 run scoreboard players set @e[name=player_spawn,type=marker,limit=1] mr_relic_rev 0
execute unless score @e[name=player_spawn,type=marker,limit=1] mr_risk_score matches -2147483648..2147483647 run scoreboard players set @e[name=player_spawn,type=marker,limit=1] mr_risk_score 0
scoreboard players set @s mr_relic_hp 0
scoreboard players set @s mr_relic_mvspd 0
scoreboard players set @s mr_relic_damage 0
scoreboard players set @s mr_relic_money 0

tag @s add mr_relic_initialized
scoreboard players set @s mr_relic_threat 0
scoreboard players set @s mr_relic_unstoppable 0
scoreboard players set @s mr_relic_quickcycle 0
scoreboard players set @s mr_relic_unstoppable_cd 0
scoreboard players set @s mr_relic_threat_timer 0
scoreboard players set @s mr_relic_quickcycle_progress 0
