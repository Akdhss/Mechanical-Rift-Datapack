# macro (runs as one mob): hp / speed come from the per-wave values computed in scale/calc
$attribute @s max_health modifier add wave_max_health_scale $(hp) add_multiplied_total
$execute if score #spd mr_scale_tmp matches 1.. run attribute @s movement_speed modifier add wave_endless_speed_scale $(speed) add_multiplied_total
