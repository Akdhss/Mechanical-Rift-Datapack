# warn-off-file execute-group
execute if score @s mr_ability_rendezvous_delay matches 1.. run return 0

scoreboard players set @s mr_ability_rendezvous_delay 5

scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3

execute unless predicate mr_b:wind_bolt if predicate mr_b:on_ground unless score @s mr_ability_rendezvous_cd matches 1.. if entity @s[tag=anchor_1_online,tag=anchor_2_online] at @s run scoreboard players set @s mr_ability_rendezvous_wind_up 5

execute unless predicate mr_b:wind_bolt if entity @s[tag=anchor_1_online,tag=!anchor_2_online] at @s run return run function mr_b:ability/spear/rendezvous/set_up_anchor_2

execute unless predicate mr_b:wind_bolt if entity @s[tag=!anchor_1_online] at @s run return run function mr_b:ability/spear/rendezvous/set_up_anchor_1


execute if predicate mr_b:wind_bolt unless entity @s[tag=!anchor_1_online,tag=!anchor_2_online] run return run function mr_b:ability/spear/rendezvous/retrieve/start

