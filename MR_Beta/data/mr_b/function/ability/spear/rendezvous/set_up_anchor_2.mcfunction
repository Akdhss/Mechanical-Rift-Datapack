

tag @s add anchor_2_online
tag @s add anchor_2_set

function mr_b:ability/spear/rendezvous/set_up/start

execute as @e[name=anchor_2] at @s run tp @e[name=anchor_2_body,predicate=mr_b:find/match_id] ~ ~ ~