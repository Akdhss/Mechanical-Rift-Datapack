give @s potion[potion_contents={custom_color:8439583},custom_name=[{"text":"[ Ultimate ] Eclipse","italic":false}],lore=[["Use to bring light and darkness into alignment, binding enemies beneath the eclipse and restoring those who have fallen."]],use_cooldown={seconds:1,cooldown_group:nondroppable},rarity=epic,consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b},food={nutrition:1,saturation:1},max_stack_size=1,custom_data={ability:true}]
tag @s add ultimate_ready
tag @s remove eclipse_used
tag @s remove eclipse_effect_used
scoreboard players reset @s mr_ability_eclipse_cd

tellraw @s ["",{text:"-- ",color:"dark_red"},{text:"[ Ultimate ] Eclipse Ready",color:"red"},{text:" --",color:"dark_red"}]

# Deep, unsettling buildup + warning tone
playsound minecraft:block.respawn_anchor.set_spawn player @s ~ ~ ~ 0.7 0.6
playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 0.6 0.5
playsound minecraft:entity.warden.heartbeat player @s ~ ~ ~ 1 0.8
# Ultimate Ready - dramatic charge + clear ping
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.8 1.0
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 2.0
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 0.6 1.2