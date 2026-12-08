execute if items entity @s weapon.* *[custom_data~{scope_available:true}] at @s run function mr_b:custom_weapon/headhunter/scope/scope_toggle
execute if items entity @s weapon.mainhand *[custom_data~{tdf_scope:true}] at @s run function mr_b:ability/crossbow/tour_de_force/scope/toggle
execute if items entity @s weapon.* *[custom_data~{mr_vape:1b}] run function mr_b:mechanics/modifiers/vape/use
advancement revoke @s only mr_b:player_generic/right_click
