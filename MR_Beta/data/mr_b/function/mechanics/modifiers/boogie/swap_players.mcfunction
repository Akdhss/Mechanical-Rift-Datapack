# Clear selections and old position markers.
tag @a remove mr_boogie_a
tag @a remove mr_boogie_b
kill @e[type=marker,tag=mr_boogie_pos_a]
kill @e[type=marker,tag=mr_boogie_pos_b]

# Select two different living party members.
execute as @r[team=rift_party,tag=party_alive] run tag @s add mr_boogie_a
execute as @r[team=rift_party,tag=party_alive,tag=!mr_boogie_a] run tag @s add mr_boogie_b
execute unless entity @a[tag=mr_boogie_b] run function mr_b:mechanics/modifiers/boogie/swap_enemy_player

# Record both original positions before moving either player.
execute as @a[tag=mr_boogie_a] at @s run summon marker ~ ~ ~ {Tags:["mr_boogie_pos_a"]}
execute as @a[tag=mr_boogie_b] at @s run summon marker ~ ~ ~ {Tags:["mr_boogie_pos_b"]}

execute if entity @a[tag=mr_boogie_a] if entity @a[tag=mr_boogie_b] if entity @e[type=marker,tag=mr_boogie_pos_a] if entity @e[type=marker,tag=mr_boogie_pos_b] run function mr_b:mechanics/modifiers/boogie/execute_swap_players

tag @a remove mr_boogie_a
tag @a remove mr_boogie_b
kill @e[type=marker,tag=mr_boogie_pos_a]
kill @e[type=marker,tag=mr_boogie_pos_b]
