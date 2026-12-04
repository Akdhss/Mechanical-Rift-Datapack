
tag @s add anchor_1_online
tag @s add anchor_1_set

function mr_b:ability/spear/rendezvous/set_up/start

execute as @e[name=anchor_1] at @s run tp @e[name=anchor_1_body,predicate=mr_b:find/match_id] ~ ~ ~
