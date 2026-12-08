# warn-off-file execute-group
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type


scoreboard players reset @s mr_ability_rendezvous_wind_up

scoreboard players operation *this uuid0 = @s uuid0
scoreboard players operation *this uuid1 = @s uuid1
scoreboard players operation *this uuid2 = @s uuid2
scoreboard players operation *this uuid3 = @s uuid3

execute unless entity @e[tag=anchor_tp,distance=..5,predicate=mr_b:find/match_id] run return fail

tag @s add teleporting

execute as @e[name=anchor_1,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_2,predicate=mr_b:find/match_id] run tag @p[tag=teleporting] add teleported
execute as @e[name=anchor_2,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_1,predicate=mr_b:find/match_id] run tag @p[tag=teleporting] add teleported

execute as @e[name=anchor_1,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_2,predicate=mr_b:find/match_id] run tp @p[tag=teleporting] ~ ~ ~
execute as @e[name=anchor_2,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_1,predicate=mr_b:find/match_id] run tp @p[tag=teleporting] ~ ~ ~

execute as @e[name=anchor_1,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_2,predicate=mr_b:find/match_id] run playsound mr_b:skill/rendezvous/rendezvous_tp1 master @a ~ ~ ~
execute as @e[name=anchor_2,distance=..5,predicate=mr_b:find/match_id] at @e[name=anchor_1,predicate=mr_b:find/match_id] run playsound mr_b:skill/rendezvous/rendezvous_tp1 master @a ~ ~ ~

execute if entity @e[name=player_spawn,tag=run_ongoing] as @e[name=anchor_1_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value redstone_block
execute if entity @e[name=player_spawn,tag=run_ongoing] as @e[name=anchor_2_body,tag=anchor_body_main,predicate=mr_b:find/match_id] run data modify entity @s block_state set value redstone_block


execute if entity @s[tag=teleported] run effect give @s slowness 2 255 true
execute if entity @s[tag=teleported] run effect give @s blindness 1 255 true
execute if entity @e[name=player_spawn,tag=run_ongoing] if entity @s[tag=teleported] run scoreboard players set @s mr_ability_rendezvous_cd 300



tag @s remove teleporting
tag @s remove teleported