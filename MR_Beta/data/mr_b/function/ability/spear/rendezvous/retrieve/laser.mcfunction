# warn-off-file target-selector-no-type



execute if entity @n[tag=anchor_tp,distance=..2] run function mr_b:ability/spear/rendezvous/retrieve/collision



scoreboard players add .distance global_range 1

execute if score .distance global_range matches ..700 positioned ^ ^ ^.25 rotated ~ ~ run function mr_b:ability/spear/rendezvous/retrieve/laser

