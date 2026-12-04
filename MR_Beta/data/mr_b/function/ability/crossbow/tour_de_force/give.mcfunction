# Kill threshold reached: hand out the Tour de Force ultimate potion.
scoreboard players reset @s mr_ability_tdf_kill
execute if entity @s[tag=ultimate_active] run return fail
execute if entity @s[tag=ultimate_ready] run return fail
give @s potion[potion_contents={custom_color:11141375},custom_name=[{"text":"[ Ultimate ] Tour de Force","italic":false}],max_stack_size=64,lore=[[{"text":"Use to ready a 4 round rifle. The each bullet deals devastating damage, especially the last."}]],rarity=epic,consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b},use_cooldown={seconds:1,cooldown_group:"minecraft:nondroppable"},custom_data={ability:true}] 1

tellraw @s ["",{text:"-- ",color:"dark_red"},{text:"[ Ultimate ] Tour de Force Ready",color:"red"},{text:" --",color:"dark_red"}]
tag @s add ultimate_ready

playsound minecraft:block.respawn_anchor.set_spawn player @s ~ ~ ~ 0.7 0.6
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.8 1.0
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 2.0
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 0.6 1.2
