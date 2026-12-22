# Face the selected test mob toward the caster who started this raycast.
# Keep wave_mob as the test target selector.
execute if entity @a[tag=test_start,limit=1] run rotate @s facing entity @a[tag=test_start,limit=1] eyes
execute store result storage mr_b:main test.distance int 1 run scoreboard players get .distance global_range
function mr_b:ability/shield/test/result with storage mr_b:main test
scoreboard players set .distance global_range 501
