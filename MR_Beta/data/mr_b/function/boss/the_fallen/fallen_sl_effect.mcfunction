# Runs as the Fallen, at the Fallen.
tag @s add mr_src
execute if entity @s[tag=collapse_ready] as @a[team=rift_party,distance=..3] run damage @s 6 magic by @e[tag=mr_src,limit=1]
execute if entity @s[tag=!collapse_ready] as @a[team=rift_party,distance=..3] run damage @s 2 magic by @e[tag=mr_src,limit=1]
execute as @e[team=rift_party,distance=..3] run effect give @s slowness 5 0 true
effect give @s minecraft:instant_damage 1 1 true

execute if entity @s[tag=!collapse_ready] if score #mr_spawn mr_difficulty matches 3.. as @a[team=rift_party,distance=..3] run tag @s add mr_bleed
execute if entity @s[tag=!collapse_ready] if score #mr_spawn mr_difficulty matches 3.. as @a[team=rift_party,distance=..3] run scoreboard players set @s mr_effect_bleed_time 50
execute if entity @s[tag=!collapse_ready] if score #mr_spawn mr_difficulty matches 3.. as @a[team=rift_party,distance=..3] run scoreboard players add @s mr_effect_bleed_stack 3
execute if entity @s[tag=!collapse_ready] if score #mr_spawn mr_difficulty matches 3.. as @e[team=rift_party,distance=..3] run item replace entity @s saddle with saddle[enchantments={"mr_b:impulse/general_upward_impulse":1},equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty"}]

execute at @s run function mr_b:boss/the_fallen/sfx/slash

particle sweep_attack ~ ~1.5 ~ 1 .3 1 0 100 force
tag @s remove fallen_wind_sl
effect clear @s slowness
scoreboard players reset @s mr_fallen_skill_wind

execute if entity @s[tag=!collapse_ready] unless entity @e[team=rift_party,distance=..3] if score #mr_spawn mr_difficulty matches 3.. run function mr_b:boss/the_fallen/fallen_skill
tag @s remove mr_src
