# Runs as the ARROW from an enchantment's projectile_spawned effect.
# Expects storage mr_b:bow shot = one entry of mr_b:bow defs (macro args).
# Replaces three near-identical copies of this logic.

# cooldown / disarm  (macro: $(cd) is the cooldown scoreboard)
$execute on origin if score @s $(cd) matches 1.. run return fail
execute on origin if entity @s[tag=mr_disarm] run return fail

# only fully charged (crit) arrows fire the special shot.
# The old version also re-matched the weapon's enchantment NBT, which projectile_spawned already guarantees.
execute unless entity @s[type=arrow,nbt={crit:true}] run return fail

# fire from the shooter, then swallow the arrow
execute on origin run function mr_b:bow/shot/fire with storage mr_b:bow shot
kill @s
