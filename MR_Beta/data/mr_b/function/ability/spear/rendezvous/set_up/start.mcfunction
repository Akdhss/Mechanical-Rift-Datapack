

tag @s add anchor_set_up

playsound mr_b:skill/rendezvous/rendezvous_deploy master @a ~ ~ ~

execute positioned ~ ~ ~ anchored eyes run function mr_b:ability/spear/rendezvous/set_up/laser
function mr_b:general/raycast/cleanup

scoreboard players reset .distance global_range
tag @s remove anchor_set_up
tag @s remove set_up_done

execute at @e[name=anchor_1,predicate=mr_b:find/match_id,limit=1] run tp @e[name=anchor_1_body,predicate=mr_b:find/match_id] ~ ~ ~
execute at @e[name=anchor_2,predicate=mr_b:find/match_id,limit=1] run tp @e[name=anchor_2_body,predicate=mr_b:find/match_id] ~ ~ ~

