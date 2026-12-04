# warn-off-file execute-group
execute if entity @s[tag=silenced] run return fail

execute if score @s mr_trap_placement_cooldown matches 1.. run return fail





scoreboard players set @s mr_trap_placement_cooldown 20


function mr_b:ability/trap/trademark/set_up/start



clear @s potion[potion_contents={custom_color:16357917}] 1

# Last Shot: record one spent Trademark charge and start the recharge timer if needed
execute if entity @s[tag=trademark_user] unless score @s mr_ability_trademark_cd matches 1.. run scoreboard players set @s mr_ability_trademark_cd 500
execute if entity @s[tag=trademark_user] run scoreboard players add @s mr_ability_trademark_count 1

playsound minecraft:block.chain.place master @a ~ ~ ~ 0.6 1.2
playsound minecraft:block.gravel.place master @a ~ ~ ~ 0.7 0.9
playsound minecraft:block.stone.place master @a ~ ~ ~ 0.5 0.8