# Can the ray advance one step (0.25 blocks) from here?  Run at the ray position, with the ray's rotation.
# Returns 1 = keep going, 0 = stop.
# Used as:  execute if function mr_b:general/raycast/step positioned ^ ^ ^.25 run function <your laser>
#
# The mid-point (0.125) is tested too, otherwise a ray could jump over thin shapes (doors are only 3/16 thick).
execute positioned ^ ^ ^.125 if block ~ ~ ~ #mr_b:raycast_partial if function mr_b:general/raycast/partial run return 0
execute positioned ^ ^ ^.25 if block ~ ~ ~ #mr_b:raycast_pass_clear run return 1
execute positioned ^ ^ ^.25 if block ~ ~ ~ #mr_b:raycast_partial unless function mr_b:general/raycast/partial run return 1
return 0
