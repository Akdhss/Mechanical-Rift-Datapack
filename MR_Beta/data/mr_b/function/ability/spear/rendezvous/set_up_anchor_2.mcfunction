

tag @s add anchor_2_online
tag @s add anchor_2_set

function mr_b:ability/spear/rendezvous/set_up/start

execute at @e[name=anchor_2,predicate=mr_b:find/match_id,limit=1] run tp @e[name=anchor_2_body,predicate=mr_b:find/match_id] ~ ~ ~