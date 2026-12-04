# Ultimate over (final bullet missed / weapon lost): remove the gun, restore movement, free the ultimate slot.
function mr_b:ability/crossbow/tour_de_force/scope/reset
clear @s *[custom_data~{weapon:tour_de_force}]
tag @s remove tdf_active
tag @s remove ultimate_active
scoreboard players reset @s mr_tdf_ammo
scoreboard players reset @s mr_tdf_shot_delay
scoreboard players reset @s mr_ability_tdf_kill
