# Rotate the ray downward (90 degrees pitch)
# Advance by 0.25 blocks
execute rotated ~ 90 positioned ^ ^ ^.05 if function mr_b:general/raycast/step run return run function mr_b:ability/trap/trap_ground_loop

# No further clear step: teleport the trap to the last valid position
tp @s ~ ~ ~