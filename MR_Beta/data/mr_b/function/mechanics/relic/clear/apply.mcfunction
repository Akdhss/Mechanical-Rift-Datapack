execute if entity @s[tag=mr_relic_applied] if score @s mr_relic_hp matches 1..3 run attribute @s minecraft:max_health modifier remove mr_b:relic_max_health
execute if entity @s[tag=mr_relic_applied] if score @s mr_relic_mvspd matches 1..3 run attribute @s minecraft:movement_speed modifier remove mr_b:relic_mvspd
execute if entity @s[tag=mr_relic_applied] if score @s mr_relic_damage matches 1..3 run attribute @s minecraft:attack_damage modifier remove mr_b:relic_damage
tag @s remove mr_relic_applied
scoreboard players set @s mr_relic_unstoppable_cd 0
scoreboard players set @s mr_relic_threat_timer 0
scoreboard players set @s mr_relic_quickcycle_progress 0
tag @s remove mr_relic_threat_viewer
tag @s remove mr_relic_unstoppable_seen
