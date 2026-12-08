# Mark the player requesting the list.
tag @s add party_list_viewer

# Close the lobby chest so chat is visible.
execute as @e[type=minecraft:chest_minecart,tag=lobby_cart] if score @s lobby_id = #me lobby_id at @s run function mr_b:ui/lobby/cart_remove

# Display the party header.
tellraw @s [{"text":"----------------------------------------","color":"green"}]
tellraw @s [{"text":"          PARTY MEMBERS","color":"green","bold":true}]
tellraw @s [{"text":"----------------------------------------","color":"green"}]

# Display players who are ready.
execute as @a[team=rift_party] if score @s ready_state matches 1 run tellraw @a[tag=party_list_viewer] ["",{"text":"[ READY ] ","color":"green","bold":true},{"selector":"@s"}]

# Display players who are not ready.
execute as @a[team=rift_party] unless score @s ready_state matches 1 run tellraw @a[tag=party_list_viewer] ["",{"text":"[ NOT READY ] ","color":"red","bold":true},{"selector":"@s"}]

tellraw @a[tag=party_list_viewer] [{"text":"----------------------------------------","color":"green"}]

# Remove temporary viewer tag.
tag @s remove party_list_viewer