# Register the marker's UUID
function mr_b:general/uuid/register

# Summon the gold block body
summon block_display ~ ~.2 ~ {Tags:["trap_body","trap_body_new"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f],translation:[-0.15f,-0.15f,-0.15f]},block_state:{id:gold_block}}

summon block_display ~ ~ ~ {Tags:["trap_body","trap_body_new","trademark_anchor"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],translation:[-0.3f,-0.3f,-0.3f]},block_state:{id:bamboo_fence}}

summon block_display ~ ~0.2 ~ {Tags:["trap_body","trap_body_new"],transformation:{left_rotation:[-0.7071f,0f,0f,0.7071f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,.6f,0.6f],translation:[-0.3f,-0.3f,-0.15f]},block_state:{id:purple_stained_glass_pane}}




# Link the body to this exact marker
scoreboard players operation @e[tag=trap_body_new] uuid0 = @s uuid0
scoreboard players operation @e[tag=trap_body_new] uuid1 = @s uuid1
scoreboard players operation @e[tag=trap_body_new] uuid2 = @s uuid2
scoreboard players operation @e[tag=trap_body_new] uuid3 = @s uuid3

# Remove temporary tag
tag @e[tag=trap_body_new] remove trap_body_new