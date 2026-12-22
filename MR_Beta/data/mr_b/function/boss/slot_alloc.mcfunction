# Hands out the lowest free boss slot (1-4) in #slot mr_boss_tmp. Every part of one boss shares its slot as mr_boss_id.
scoreboard players set #slot mr_boss_tmp 0
execute if score #slot mr_boss_tmp matches 0 unless entity @e[tag=boss,scores={mr_boss_id=1}] run scoreboard players set #slot mr_boss_tmp 1
execute if score #slot mr_boss_tmp matches 0 unless entity @e[tag=boss,scores={mr_boss_id=2}] run scoreboard players set #slot mr_boss_tmp 2
execute if score #slot mr_boss_tmp matches 0 unless entity @e[tag=boss,scores={mr_boss_id=3}] run scoreboard players set #slot mr_boss_tmp 3
execute if score #slot mr_boss_tmp matches 0 run scoreboard players set #slot mr_boss_tmp 4
execute store result storage mr_b:boss ctx.id int 1 run scoreboard players get #slot mr_boss_tmp
