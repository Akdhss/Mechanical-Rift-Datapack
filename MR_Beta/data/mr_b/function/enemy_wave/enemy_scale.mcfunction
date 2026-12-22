# Runs as ONE freshly spawned mob. HP / endless speed scaling is data driven (enemy_wave/scale/*).
function mr_b:enemy_wave/scale/apply with storage mr_b:scale calc

attribute @s movement_speed modifier add wave_movement_speed_scale .25 add_multiplied_base

execute if entity @s[type=endermite] run attribute @s movement_speed modifier add runner_movement_speed_scale .3 add_multiplied_base
execute if entity @s[type=cave_spider] run attribute @s movement_speed modifier add runner_movement_speed_scale .35 add_multiplied_base
execute if entity @s[type=spider] run attribute @s movement_speed modifier add runner_movement_speed_scale .4 add_multiplied_base
execute if entity @s[type=wolf] run attribute @s movement_speed modifier add runner_movement_speed_scale .45 add_multiplied_base

execute if entity @s[type=iron_golem] run attribute @s movement_speed modifier add elite_movement_speed_scale -.25 add_multiplied_base
execute if entity @s[type=piglin_brute] run attribute @s movement_speed modifier add elite_movement_speed_scale -.25 add_multiplied_base

execute if entity @s[tag=!mr_risk_fortified] if score #mr_spawn mr_player_misc_setting_9 matches 1.. run function mr_b:mechanics/risk/enemy_fortify

execute store result score #rnd mr_scale_tmp run random value 1..5
execute if score #rnd mr_scale_tmp matches 1 run attribute @s movement_speed modifier add random_movement_speed_variation -.05 add_multiplied_total
execute if score #rnd mr_scale_tmp matches 2 run attribute @s movement_speed modifier add random_movement_speed_variation -.1 add_multiplied_total
execute if score #rnd mr_scale_tmp matches 4 run attribute @s movement_speed modifier add random_movement_speed_variation .05 add_multiplied_total
execute if score #rnd mr_scale_tmp matches 5 run attribute @s movement_speed modifier add random_movement_speed_variation .1 add_multiplied_total

function mr_b:enemy_wave/party/party_check

data modify entity @s Health set value 10000f
