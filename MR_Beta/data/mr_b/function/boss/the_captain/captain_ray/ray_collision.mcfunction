tag @s add silenced
execute if entity @e[tag=captain_ray,tag=boss_invulnerable,limit=1] run damage @s 4 mob_projectile by @e[tag=captain_ray,limit=1]
execute if entity @e[tag=captain_ray,tag=!boss_invulnerable,limit=1] run damage @s 14 mob_projectile by @e[tag=captain_ray,limit=1]
execute if score @s mr_effect_silence_time matches ..100 run scoreboard players set @s mr_effect_silence_time 100

bossbar add silence_effect [{"text":"Silence Duration","bold":true,"color":"white"}]
bossbar set minecraft:silence_effect color white
bossbar set minecraft:silence_effect players @a[tag=silenced]

bossbar set minecraft:silence_effect max 100

