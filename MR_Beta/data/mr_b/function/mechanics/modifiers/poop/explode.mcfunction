# Reset first so this can only explode once per pressure cycle.
scoreboard players set @s mr_mod_poop_pressure 0
scoreboard players set @s mr_mod_poop_timer 0
scoreboard players set @s mr_mod_poop_warning 0

particle minecraft:explosion_emitter ~ ~1 ~
particle minecraft:poof ~ ~1 ~ 1.5 1 1.5 0.2 50
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 0.9 0.7
damage @s 14 mr_b:explosion

# Stun every nearby party member, including the player who exploded.
execute at @s as @a[team=rift_party,distance=..6,tag=party_alive] run function mr_b:mechanics/modifiers/poop/stun
execute at @s as @e[team=rift_enemy,distance=..6] run function mr_b:mechanics/modifiers/poop/stun
