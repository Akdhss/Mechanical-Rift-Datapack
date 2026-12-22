# Match only the anchors owned by this player.
scoreboard players reset @s mr_ability_rendezvous_wind_up
scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3
# Return after choosing a source anchor, avoiding a second teleport branch.
execute if entity @e[name=anchor_1,distance=..5,predicate=mr_b:find/match_id] run return run function mr_b:ability/spear/rendezvous/switch/anchor_1
execute if entity @e[name=anchor_2,distance=..5,predicate=mr_b:find/match_id] run return run function mr_b:ability/spear/rendezvous/switch/anchor_2
return fail
