# Distance is retained as the impulse level, but the per-level increase is now very small.
# The impulse points along the player's look direction, so pitch controls the vertical component.
$item replace entity @s saddle with saddle[enchantments={"mr_b:impulse/default":$(distance)},equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty"}]
