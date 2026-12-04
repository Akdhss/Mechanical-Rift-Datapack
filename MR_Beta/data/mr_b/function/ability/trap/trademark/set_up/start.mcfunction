

tag @s add trademark_set_up



execute positioned ~ ~ ~ anchored eyes run function mr_b:ability/trap/trademark/set_up/laser
function mr_b:general/raycast/cleanup

scoreboard players reset .distance global_range
tag @s remove trademark_set_up
tag @s remove set_up_done

playsound mr_b:skill/trademark/trd_place master @a ~ ~ ~

