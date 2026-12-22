tag @s add teleported
execute if data storage mr_b:main gamestate.run_ongoing as @e[name=anchor_1_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value redstone_block
execute if data storage mr_b:main gamestate.run_ongoing as @e[name=anchor_2_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value redstone_block
effect give @s slowness 2 255 true
effect give @s blindness 1 255 true
execute if data storage mr_b:main gamestate.run_ongoing run scoreboard players set @s mr_ability_rendezvous_cd 300
tag @s remove teleported
