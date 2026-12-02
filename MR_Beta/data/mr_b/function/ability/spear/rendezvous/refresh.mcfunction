# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type
execute as @e[name=anchor_1_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value gold_block
execute as @e[name=anchor_2_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value gold_block

title @s actionbar [{text:"-- Rendezvous Refreshed! --",color:"gold"}]

playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.9 1.8
playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.7 1.3
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.8 1.6
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.9