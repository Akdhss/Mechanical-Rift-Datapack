# Reuse Mechanical Rift's existing stun tick, post effect, and expiry handling.
tag @s add mr_stun
execute if score @s mr_effect_stun_time matches ..200 run scoreboard players set @s mr_effect_stun_time 200
execute store result bossbar stun_effect max run scoreboard players get @s mr_effect_stun_time
execute store result bossbar silence_effect max run scoreboard players get @s mr_effect_stun_time
execute store result bossbar disarm_effect max run scoreboard players get @s mr_effect_stun_time
