title @s actionbar {text:"-- You have bought The Last Shot --",bold:true,color:"gold"}
scoreboard players remove @s mr_shop_player_currency 850
item replace entity @s armor.head with netherite_helmet[trim={pattern:spire,material:resin},enchantments={unbreaking:1}] 1
item replace entity @s armor.chest with netherite_chestplate[trim={pattern:shaper,material:copper},enchantments={unbreaking:1}] 1
item replace entity @s armor.legs with netherite_leggings[trim={pattern:silence,material:resin},enchantments={unbreaking:1}] 1
item replace entity @s armor.feet with netherite_boots[trim={pattern:rib,material:resin},enchantments={unbreaking:1}] 1
scoreboard players set @s mr_custom_weapon_headhunter_ammo 8
function mr_b:custom_weapon/headhunter/give
function mr_b:ability/spear/rendezvous/give

give @s potion[potion_contents={custom_color:16357917},custom_name=[{"text":"Trademark","italic":false}],lore=[[{"text":"Deploy a hidden trap that marks and detonates on nearby enemies."}]],max_stack_size=64,rarity=epic,consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b},use_cooldown={seconds:1,cooldown_group:"minecraft:nondroppable"},custom_data={ability:true}] 2
scoreboard players reset @s mr_ability_trademark_cd
scoreboard players reset @s mr_ability_trademark_count
tag @s add trademark_user
give @s cooked_beef 36
give @s ender_pearl 4
scoreboard players reset @s mr_ability_tdf_kill

tag @s add has_rendezvous
tag @s add has_headhunter
tag @s add has_ultimate
tag @s add tour_de_force_user
tag @s add headhunter_user
scoreboard players reset @s mr_shop_item_set
tag @s add item_set_bought
tag @s add class_dps
advancement grant @s only mr_b:item_set_shop/item_set_11
