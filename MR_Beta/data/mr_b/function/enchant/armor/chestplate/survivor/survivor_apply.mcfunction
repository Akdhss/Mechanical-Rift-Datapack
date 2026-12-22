# Recalculate continuously so Survivor continues scaling beyond round five.
attribute @s max_health modifier remove survivor_max_hp
scoreboard players operation .survivor mr_temp = #mr_spawn mr_wave_count
execute store result storage mr_b:survivor amount double 0.1 run scoreboard players get .survivor mr_temp
function mr_b:enchant/armor/chestplate/survivor/survivor_apply_macro with storage mr_b:survivor
