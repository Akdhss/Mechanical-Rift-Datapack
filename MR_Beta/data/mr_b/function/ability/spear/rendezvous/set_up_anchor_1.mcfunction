
tag @s add anchor_1_online
tag @s add anchor_1_set

function mr_b:ability/spear/rendezvous/set_up/start

execute at @e[name=anchor_1,predicate=mr_b:find/match_id,limit=1] run tp @e[name=anchor_1_body,predicate=mr_b:find/match_id] ~ ~ ~
