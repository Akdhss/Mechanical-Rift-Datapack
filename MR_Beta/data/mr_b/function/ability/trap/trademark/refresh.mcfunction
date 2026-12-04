# Restore one spent Trademark charge
scoreboard players reset @s mr_ability_trademark_cd
scoreboard players remove @s mr_ability_trademark_count 1

give @s potion[potion_contents={custom_color:16357917},custom_name=[{"text":"Trademark","italic":false}],lore=[[{"text":"Deploy a hidden trap that marks and detonates on nearby enemies."}]],max_stack_size=64,rarity=epic,consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b},use_cooldown={seconds:1,cooldown_group:"minecraft:nondroppable"},custom_data={ability:true}] 1

title @s actionbar [{text:"-- Trademark Refreshed! --",color:"gold"}]
execute if score @s mr_ability_trademark_count matches 1.. run scoreboard players set @s mr_ability_trademark_cd 500
