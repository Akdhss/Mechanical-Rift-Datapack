# Runs as the shooter, at the arrow's position (same context the old *_tag functions had).
$tag @s add $(tag)
$scoreboard players set @s $(cd) $(ticks)

scoreboard players reset .distance global_range
$execute at @s positioned ~ ~ ~ anchored eyes run function $(laser)
scoreboard players reset .distance global_range
tag @e[tag=mr_ray_hit] remove mr_ray_hit

$title @s actionbar [{text:"-- $(name) on Cooldown --",color:"gray"}]
item replace entity @s saddle with saddle[enchantments={"mr_b:impulse/bow_impulse":6},equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty"}]

$function $(sfx)
$tag @s remove $(tag)
