# warn-off-file execute-group
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type

tag @s add set_up_done

execute if entity @s[tag=anchor_1_set] run summon armor_stand ~ ~ ~ {CustomName:"anchor_1",Tags:["newly_set","anchor_tp"],Invisible:1b,DisabledSlots:4144959,attributes:[{id:scale,base:.5f}],PersistenceRequired:1b,NoGravity:1b}
execute if entity @s[tag=anchor_2_set] run summon armor_stand ~ ~ ~ {CustomName:"anchor_2",Tags:["newly_set","anchor_tp"],Invisible:1b,DisabledSlots:4144959,attributes:[{id:scale,base:.5f}],PersistenceRequired:1b,NoGravity:1b}

execute as @e[tag=newly_set] at @s if block ~ ~-.5 ~ air run function mr_b:ability/trap/trap_ground
execute as @e[tag=newly_set] at @s if block ~ ~-1 ~ air run function mr_b:ability/trap/trap_ground
execute as @e[tag=newly_set] at @s if block ~ ~-1.5 ~ air run function mr_b:ability/trap/trap_ground

execute if score @s mr_ability_rendezvous_cd matches ..0 if entity @s[tag=anchor_1_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body","anchor_body_main"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.35f,.8f,.35f],translation:[-0.175f,0f,-0.175f]},CustomName:"anchor_1_body",block_state:{id:gold_block},Glowing:1b}

execute if score @s mr_ability_rendezvous_cd matches 1.. if entity @s[tag=anchor_1_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body","anchor_body_main"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.35f,.8f,.35f],translation:[-0.175f,0f,-0.175f]},CustomName:"anchor_1_body",block_state:{id:redstone_block},Glowing:1b}

execute if entity @s[tag=anchor_1_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.5f,.9f,.5f],translation:[-0.25f,0f,-0.25f]},CustomName:"anchor_1_body",block_state:{id:orange_stained_glass},Glowing:1b}

execute if entity @s[tag=anchor_1_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.7f,.1f,.7],translation:[-0.35f,0f,-0.35f]},CustomName:"anchor_1_body",block_state:{id:coal_block},Glowing:1b}


execute if score @s mr_ability_rendezvous_cd matches ..0 if entity @s[tag=anchor_2_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body","anchor_body_main"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.35f,.8f,.35f],translation:[-0.175f,0f,-0.175f]},CustomName:"anchor_2_body",block_state:{id:gold_block},Glowing:1b}

execute if score @s mr_ability_rendezvous_cd matches 1.. if entity @s[tag=anchor_2_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body","anchor_body_main"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.35f,.8f,.35f],translation:[-0.175f,0f,-0.175f]},CustomName:"anchor_2_body",block_state:{id:redstone_block},Glowing:1b}

execute if entity @s[tag=anchor_2_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.5f,.9f,.5f],translation:[-0.25f,0f,-0.25f]},CustomName:"anchor_2_body",block_state:{id:orange_stained_glass},Glowing:1b}

execute if entity @s[tag=anchor_2_set] run summon block_display ~ ~ ~ {Tags:["newly_set","anchor_body"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[.7f,.1f,.7f],translation:[-0.35f,0f,-0.35f]},CustomName:"anchor_2_body",block_state:{id:coal_block},Glowing:1b}



scoreboard players operation @e[tag=newly_set] uuid0 = @s uuid0
scoreboard players operation @e[tag=newly_set] uuid1 = @s uuid1
scoreboard players operation @e[tag=newly_set] uuid2 = @s uuid2
scoreboard players operation @e[tag=newly_set] uuid3 = @s uuid3

tag @s remove anchor_1_set
tag @s remove anchor_2_set

tag @e[tag=newly_set,predicate=mr_b:find/match_id] remove newly_set

