clear @s potion[potion_contents={custom_color:11141375}] 1

# Base is the Headhunter weapon: piercing "stab" attack fires the shot through the enchant's post_piercing_attack.
give @s netherite_sword[custom_name=[{"text":"Tour de Force","italic":false}],rarity=epic,enchantments={"mr_b:weapon/crossbow/tour_de_force/tour_de_force":1},attack_animation={type:"none"},piercing_weapon={deals_knockback:false,dismounts:false},consumable={consume_seconds:999999,animation:crossbow,has_consume_particles:false},unbreakable={},use_cooldown={seconds:1,cooldown_group:nondroppable},custom_data={weapon:tour_de_force,tdf_scope:true},attribute_modifiers=[{type:entity_interaction_range,amount:0,operation:add_value,id:"tdf_interaction"}],item_model="crossbow"] 1

scoreboard players set @s mr_tdf_ammo 4
scoreboard players set @s mr_tdf_shot_delay 20
scoreboard players set @s mr_tdf_scope 0

tag @s add tdf_active
tag @s add ultimate_active
tag @s remove ultimate_ready

item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"minecraft:charged_projectiles":[{"id":"minecraft:arrow","count":1}]}}


tellraw @a [{text:"[",bold:true,color:"dark_green"},{selector:"@s"},{text:"]",bold:true,color:"dark_green"},{text:" You want to play? Let's play",bold:true,italic:true,color:"dark_red"}]

playsound mr_b:skill/tour_de_force/tdf_cast master @s ~ ~ ~
