execute at @e[type=marker,tag=mr_boogie_pos_a,limit=1] run particle minecraft:portal ~ ~1 ~ 0.45 0.8 0.45 0.15 30
execute at @e[type=marker,tag=mr_boogie_pos_b,limit=1] run particle minecraft:portal ~ ~1 ~ 0.45 0.8 0.45 0.15 30
execute as @a[tag=mr_boogie_a] run tp @s @e[type=marker,tag=mr_boogie_pos_b,limit=1]
execute as @e[team=rift_enemy,tag=mr_boogie_b] run tp @s @e[type=marker,tag=mr_boogie_pos_a,limit=1]
playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 0.8 1
