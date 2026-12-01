title @s actionbar {text:"-- You have bought the Equinox Kit --",bold:true,color:"gold"}
scoreboard players remove @s mr_shop_player_currency 850
item replace entity @s armor.head with netherite_helmet[trim={material:"redstone",pattern:"minecraft:tide"}] 1
item replace entity @s armor.chest with netherite_chestplate[enchantments={"mr_b:armor/chest/lily/lily":1},trim={material:"emerald",pattern:"minecraft:bolt"}] 1
item replace entity @s armor.legs with netherite_leggings[enchantments={"mr_b:armor/legs/season/season":1},trim={material:"emerald",pattern:"minecraft:wild"}] 1
item replace entity @s armor.feet with netherite_boots[trim={material:"redstone",pattern:"minecraft:bolt"}] 1

give @s bow[custom_name="Dusk's Mea Culpa",rarity=epic,enchantments={infinity:1,power:5,unbreaking:3,"mr_b:weapon/bow/debilitation/debilitation":1}] 1
give @s bow[custom_name="Dawn's Good Intentions",rarity=epic,enchantments={infinity:1,power:2,punch:2,unbreaking:3,"mr_b:weapon/bow/aetherline/aetherline":1}] 1
give @s cooked_beef 36
give @s ender_pearl 4

scoreboard players reset @s mr_ability_eclipse_cd
scoreboard players reset @s mr_ability_eclipse_wind_up

give @s potion[potion_contents={custom_color:8439583},custom_name=[{"text":"[ Ultimate ] Eclipse","italic":false}],lore=[["Use to bring light and darkness into alignment, binding enemies beneath the eclipse and restoring those who have fallen."]],rarity=epic,consumable={consume_seconds:1000000000,animation:bow,has_consume_particles:0b},use_cooldown={seconds:1,cooldown_group:nondroppable},max_stack_size=1,custom_data={ability:true}]


give @s potion[max_stack_size=99,consumable={consume_seconds:.5,animation:"drink",sound:"item.totem.use"},potion_contents={potion:"minecraft:strong_healing",custom_effects:[{id:"minecraft:absorption",amplifier:1,duration:200,show_particles:0b,show_icon:0b},{id:"minecraft:speed",amplifier:1,duration:200,show_particles:0b,show_icon:0b}]},custom_name={"bold":true,"color":"dark_aqua","text":"Emergency Kit II"}] 1

item replace entity @s container.17 with arrow

scoreboard players reset @s mr_shop_item_set
tag @s add item_set_bought
tag @s add eclipse_user

tag @s add class_support

advancement grant @s only mr_b:item_set_shop/item_set_6