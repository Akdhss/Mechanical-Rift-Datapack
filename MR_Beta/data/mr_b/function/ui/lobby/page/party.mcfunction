# Lobby UI page: Party Settings (runs as the lobby chest minecart)
# warn-off-file execute-group

# background
item replace entity @s container.0 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.1 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.2 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.3 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.5 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.6 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.7 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.8 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.9 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.10 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.12 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.13 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.14 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.16 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.17 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.18 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.19 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.20 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.21 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.23 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.24 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.25 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1
item replace entity @s container.26 with minecraft:green_stained_glass_pane[custom_data={lobby_item:1b},tooltip_display={hide_tooltip:true}] 1

# buttons
item replace entity @s container.4 with minecraft:totem_of_undying[custom_data={lobby_item:1b,btn:"none"},custom_name={text:"Party Settings",italic:false,color:"green",bold:true}] 1
item replace entity @s container.11 with minecraft:creeper_banner_pattern[custom_data={lobby_item:1b,btn:"invite"},custom_name={text:"Invite Player",italic:false,color:"green",bold:true},lore=[{text:"Sends a clickable invite list to chat.",italic:false,color:"gray"}]] 1
item replace entity @s container.12 with minecraft:flower_banner_pattern[custom_data={lobby_item:1b,btn:"kick"},custom_name={text:"Kick Player",italic:false,color:"red",bold:true},lore=[{text:"Start a party-wide vote to remove a player.",italic:false,color:"gray"}]] 1
item replace entity @s container.22 with minecraft:arrow[custom_data={lobby_item:1b,btn:"go_home"},custom_name={text:"Back",italic:false,color:"white",bold:true}] 1
item replace entity @s container.14 with minecraft:player_head[custom_data={lobby_item:1b,btn:"party_list"},custom_name={text:"Party Members",italic:false,color:"aqua",bold:true},lore=[{text:"View every party member and their ready status.",italic:false,color:"gray"}]] 1
item replace entity @s container.15 with minecraft:redstone[custom_data={lobby_item:1b,btn:"leave_party"},custom_name={text:"Leave Party",italic:false,color:"red",bold:true},lore=[{text:"Leave your current party.",italic:false,color:"gray"}]] 1