item replace entity @s container.8 with minecraft:ender_eye[minecraft:custom_data={shop_item:1b,btn_id:glossary},minecraft:custom_name='Back to Glossary'] 1
item replace entity @s container.7 with minecraft:enchanted_golden_apple[minecraft:custom_data={shop_item:1b,btn_id:consumable},minecraft:custom_name='Consumables'] 1
item replace entity @s container.16 with minecraft:diamond_chestplate[minecraft:custom_data={shop_item:1b,btn_id:equipment},minecraft:custom_name='Equipment'] 1
item replace entity @s container.17 with minecraft:enchanted_book[minecraft:custom_data={shop_item:1b,btn_id:enchantment},minecraft:custom_name='Enchantments'] 1
item replace entity @s container.25 with minecraft:arrow[minecraft:custom_data={shop_item:1b,btn_id:back_btn,btn_tag:nav},minecraft:custom_name='"<- Previous Page"'] 1
item replace entity @s container.26 with minecraft:arrow[minecraft:custom_data={shop_item:1b,btn_id:next_btn,btn_tag:nav},minecraft:custom_name='"Next Page ->"'] 1
item replace entity @s container.0 with minecraft:yellow_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.9 with minecraft:yellow_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.18 with minecraft:yellow_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.6 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.15 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]
item replace entity @s container.24 with minecraft:black_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}]

# Mobility abilities — original book order
item replace entity @s container.1 with minecraft:potion[minecraft:potion_contents={custom_color:16770196},minecraft:lore=[[{"text":"[1x] Costs 125 Nitronic","italic":false}],[{"text":"Quickly jump up and slam down, dealing a shockwave upon landing that deals massive damage to enemies whilst restoring the user's health and hunger.","italic":false}]],minecraft:custom_name={"text":"Descension","italic":false,"color":"yellow","bold":true},minecraft:rarity=epic,minecraft:custom_data={shop_item:1b,btn_id:1,btn_tag:ability}] 1
item replace entity @s container.2 with minecraft:potion[minecraft:potion_contents={custom_color:9078660},minecraft:lore=[[{"text":"[1x] Costs 75 Nitronic","italic":false}],[{"text":"Quickly move in the direction you are moving at.","italic":false}]],minecraft:custom_name={"text":"Guiding Wind","italic":false,"color":"yellow","bold":true},minecraft:rarity=epic,minecraft:custom_data={shop_item:1b,btn_id:2,btn_tag:ability}] 1

item replace entity @s container.3 with minecraft:potion[minecraft:potion_contents={custom_color:16046141},minecraft:lore=[[{"text":"[1x] Costs 175 Nitronic","italic":false}],[{"text":"Unique ability. Deploy an anchor and teleport back to its location.","italic":false}],[{"text":"Only one copy may be owned.","color":"gold","italic":false}]],minecraft:custom_name={"text":"Rendezvous","italic":false,"color":"yellow","bold":true},minecraft:rarity=epic,minecraft:custom_data={shop_item:1b,btn_id:3,btn_tag:ability}] 1


# Magenta panes clear unused item slots when changing pages.

item replace entity @s container.4 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.5 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.10 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.11 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.12 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.13 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.14 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.19 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.20 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.21 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.22 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.23 with minecraft:magenta_stained_glass_pane[minecraft:custom_data={shop_item:1b},tooltip_display={hide_tooltip:true}] 1

execute if entity @p[tag=item_set_bought,tag=!class_freemix,tag=player_input_ui] run item replace entity @s container.1 with minecraft:barrier[minecraft:custom_data={shop_item:1b},minecraft:custom_name={"text":"Descension - Class Locked","color":"red","italic":false},minecraft:lore=[[{"text":"Unavailable after selecting a class.","color":"dark_red","italic":false}]]] 1
execute if entity @p[tag=item_set_bought,tag=!class_freemix,tag=player_input_ui] run item replace entity @s container.2 with minecraft:barrier[minecraft:custom_data={shop_item:1b},minecraft:custom_name={"text":"Guiding Wind - Class Locked","color":"red","italic":false},minecraft:lore=[[{"text":"Unavailable after selecting a class.","color":"dark_red","italic":false}]]] 1
execute if entity @p[tag=item_set_bought,tag=!class_freemix,tag=player_input_ui] run item replace entity @s container.3 with minecraft:barrier[minecraft:custom_data={shop_item:1b},minecraft:custom_name={"text":"Rendezvous - Class Locked","color":"red","italic":false},minecraft:lore=[[{"text":"Unavailable after selecting a class.","color":"dark_red","italic":false}]]] 1
