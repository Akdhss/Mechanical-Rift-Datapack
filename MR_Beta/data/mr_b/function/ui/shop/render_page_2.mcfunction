#navigation top left
item replace entity @s container.8 with minecraft:ender_eye[minecraft:custom_data={shop_item:1b,btn_id:glossary},minecraft:custom_name='Back to Glossary'] 1
item replace entity @s container.7 with minecraft:enchanted_book[minecraft:custom_data={shop_item:1b,btn_id:enchantment},minecraft:custom_name='Enchantment'] 1
item replace entity @s container.16 with minecraft:honey_bottle[minecraft:custom_data={shop_item:1b,btn_id:ability},minecraft:custom_name='Abilities'] 1
item replace entity @s container.17 with minecraft:enchanted_golden_apple[minecraft:custom_data={shop_item:1b,btn_id:consumable},minecraft:custom_name='Consumables'] 1

#navigation bottom left
item replace entity @s container.25 with minecraft:barrier[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.26 with minecraft:barrier[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]


item replace entity @s container.10 with diamond_spear[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"A weapon that pokes and lunge, ","italic":false}],[{"text":"dealing more damage the faster the user.","italic":false}],[{"text":"Has a very slow attack speed.","italic":false}]],item_name=[{"text":"Diamond Spear","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:1,btn_tag:equipment}]

item replace entity @s container.11 with diamond_sword[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"A weapon with a sweep attack that can hit several enemies. ","italic":false}],[{"text":"Has a medium attack speed.","italic":false}]],item_name=[{"text":"Diamond Sword","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:2,btn_tag:equipment}]

item replace entity @s container.12 with diamond_chestplate[lore=[[{"text":"[1x] Costs 75 Nitronic","italic":false}],"",[{"text":"Grants a full set of Diamond armor to the user.","italic":false}]],item_name=[{"text":"Diamond Armor","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:3,btn_tag:equipment}]

item replace entity @s container.13 with diamond_axe[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"A weapon with a strong single-target attack. ","italic":false}],[{"text":"Has a slow attack speed.","italic":false}]],item_name=[{"text":"Diamond Axe","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:4,btn_tag:equipment}]

item replace entity @s container.14 with minecraft:shield[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"An equipment usable in the off-hand slot that blocks damage when held.","italic":false}]],item_name=[{"text":"Shield","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:5,btn_tag:equipment}]


item replace entity @s container.19 with bow[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"A weapon that shoots arrows at a decent range. ","italic":false}],[{"text":"Has a medium attack speed.","italic":false}]],item_name=[{"text":"Bow","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:6,btn_tag:equipment}]

item replace entity @s container.20 with crossbow[lore=[[{"text":"[1x] Costs 100 Nitronic","italic":false}],"",[{"text":"A weapon that has to load arrows beforehand before shooting.","italic":false}],[{"text":"Has a very slow attack speed but stays loaded.","italic":false}]],item_name=[{"text":"Crossbow","color":"dark_gray",bold:true}],rarity=epic,custom_data={shop_item:1b,btn_id:7,btn_tag:equipment}]



#black border left side & right side
item replace entity @s container.0 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.9 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.18 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]

item replace entity @s container.6 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.15 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.24 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]


#magenta border up & down
item replace entity @s container.1 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.2 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.3 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.4 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.5 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]

item replace entity @s container.21 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.22 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.23 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]












item replace entity @s container.21 with minecraft:netherite_sword[lore=[[{"text":"[1x] Costs 150 Nitronic","italic":false}], [{"text":"Unique: Only one copy may be owned at a time.","color":"gold","italic":false}], [ {"text":"A precision sidearm with a scope and powerful headshots.","italic":false}]],item_name=[{"text":"Headhunter","color":"dark_gray","bold":true}],rarity=epic,custom_data={shop_item:1b,btn_id:8,btn_tag:equipment}] 1

execute if entity @p[tag=item_set_bought,tag=!class_freemix,tag=player_input_ui] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_data={shop_item:1b},minecraft:custom_name={"text":"Headhunter - Class Locked","color":"red","italic":false},minecraft:lore=[[{"text":"Unavailable after selecting a class.","color":"dark_red","italic":false}]]] 1