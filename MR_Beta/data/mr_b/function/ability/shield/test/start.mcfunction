# Begin the raycast from the caster's eyes and preserve the caster's rotation.
# The test target remains wave_mob; test_start identifies the caster for the pull direction.
tag @s add test_start
scoreboard players set .distance global_range 0
execute at @s anchored eyes rotated as @s run function mr_b:ability/shield/test/laser
scoreboard players reset .distance global_range
tag @s remove test_start
