execute as @e[name=sanc_obelisk] at @s as @a[team=rift_party,distance=..7.5] run effect give @s regeneration 2 2 false

execute as @e[name=sanc_obelisk] at @s as @a[team=rift_party,distance=..7.5] run item replace entity @s armor.body with saddle[equippable={slot:"body",equip_sound:"intentionally_empty"},enchantments={"mr_b:base/heal":4}]

execute as @e[name=sanc_obelisk] at @s as @e[team=rift_party,distance=..7.5] run effect give @s resistance 2 1 false
execute if entity @e[name=sanc_obelisk] run summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_sanc_effect","mr_timer_unset"]}
execute if entity @e[name=sanc_obelisk] run execute as @e[tag=mr_timer_sanc_effect,tag=mr_timer_unset] run scoreboard players set @s mr_timer 40
execute if entity @e[name=sanc_obelisk] run tag @e[tag=mr_timer_sanc_effect,tag=mr_timer_unset] remove mr_timer_unset