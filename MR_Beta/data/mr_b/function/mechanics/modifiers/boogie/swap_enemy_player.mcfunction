# Clear selections and old position markers.
tag @a remove mr_boogie_a
tag @e[team=rift_enemy] remove mr_boogie_b
kill @e[type=marker,tag=mr_boogie_pos_a]
kill @e[type=marker,tag=mr_boogie_pos_b]

# Select one living party member and one active wave enemy.
execute as @r[team=rift_party,tag=party_alive] run tag @s add mr_boogie_a
execute as @e[team=rift_enemy,tag=wave_mob,sort=random,limit=1] run tag @s add mr_boogie_b

# Record both positions.
execute as @a[tag=mr_boogie_a] at @s run summon marker ~ ~ ~ {Tags:["mr_boogie_pos_a"]}
execute as @e[team=rift_enemy,tag=mr_boogie_b] at @s run summon marker ~ ~ ~ {Tags:["mr_boogie_pos_b"]}

execute if entity @a[tag=mr_boogie_a] if entity @e[team=rift_enemy,tag=mr_boogie_b] if entity @e[type=marker,tag=mr_boogie_pos_a] if entity @e[type=marker,tag=mr_boogie_pos_b] run function mr_b:mechanics/modifiers/boogie/execute_swap_enemy_player

tag @a remove mr_boogie_a
tag @e[team=rift_enemy] remove mr_boogie_b
kill @e[type=marker,tag=mr_boogie_pos_a]
kill @e[type=marker,tag=mr_boogie_pos_b]
