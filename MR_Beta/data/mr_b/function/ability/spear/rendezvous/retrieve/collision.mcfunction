# warn-off-file execute-group
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type

scoreboard players add .distance global_range 800
say retrieve

execute if entity @n[name=anchor_1,distance=..3,predicate=mr_b:find/match_id] run return run function mr_b:ability/spear/rendezvous/retrieve/anchor_1


execute if entity @n[name=anchor_2,distance=..3,predicate=mr_b:find/match_id] run return run function mr_b:ability/spear/rendezvous/retrieve/anchor_2


