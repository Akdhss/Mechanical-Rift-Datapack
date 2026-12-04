# warn-off-file execute-group
## Called from tf_raycast:raycast upon any targets whose hitbox collides with the raycast

#### What you do to the target is up to you
execute if entity @p[tag=raycast_hh,tag=headhunter_user] run item replace entity @s armor.body with stone_button[enchantments={"mr_b:enemy/death_check":1},equippable={slot:body}]
execute if entity @p[tag=raycast_hh,tag=headhunter_user] run function mr_b:enemy_wave/enemy/death_effect/check
execute if entity @p[tag=raycast_hh,tag=headhunter_user] run tag @s add trademark_death_spawn

execute if entity @s[tag=hh_hit] run return fail
tag @s add hh_hit
# Detect Headshots/bodyshots/legshots
execute positioned ~ ~0.35 ~ unless entity @s[dx=0,tag=!raycast_hh] positioned ~ ~-0.3 ~ run function mr_b:custom_weapon/headhunter/raycast/collision/headshot

execute positioned ~ ~0.35 ~ if entity @s[dx=0,tag=!raycast_hh] positioned ~ ~-2 ~ if entity @s[dx=0] run function mr_b:custom_weapon/headhunter/raycast/collision/bodyshot

execute positioned ~ ~-1.95 ~ unless entity @s[dx=0,tag=!raycast_hh] run function mr_b:custom_weapon/headhunter/raycast/collision/legshot



#execute as @s[name=double_tap_orb] as @a[tag=raycast_blade_call] run function mr_b:enchant/sword/blade_call/blade_call_refresh

particle crit ~ ~ ~ 0 0 0 0 5



execute if entity @p[tag=raycast_hh,tag=!headhunter_user] run return fail
execute unless score @p[tag=raycast_hh] mr_custom_weapon_headhunter_ammo matches 5 unless score @p[tag=raycast_hh] mr_custom_weapon_headhunter_ammo matches 1 run return fail

damage @s 30 mr_b:true by @a[tag=raycast_hh,limit=1]
tag @s add mr_bind
execute if score @s mr_effect_bind_time matches ..200 run scoreboard players set @s mr_effect_bind_time 200
execute as @a[tag=mr_bind] store result bossbar bind_effect max run scoreboard players get @s mr_effect_bind_time
#### Max out range to end the raycast


