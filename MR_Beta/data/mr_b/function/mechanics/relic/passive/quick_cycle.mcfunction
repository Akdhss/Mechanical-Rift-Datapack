# One extra tick of cooldown progress for each 100 accumulated percentage points.
execute if score @s mr_ability_sanc_cd matches 1.. run scoreboard players remove @s mr_ability_sanc_cd 1
execute if score @s mr_ability_sanc_cd_ability matches 1.. run scoreboard players remove @s mr_ability_sanc_cd_ability 1
execute if score @s mr_ability_guide_cd matches 1.. run scoreboard players remove @s mr_ability_guide_cd 1
execute if score @s mr_ability_castle_cd matches 1.. run scoreboard players remove @s mr_ability_castle_cd 1
execute if score @s mr_ability_frost_touch_cd matches 1.. run scoreboard players remove @s mr_ability_frost_touch_cd 1
execute if score @s mr_ability_frost_touch_cd_refresh matches 1.. run scoreboard players remove @s mr_ability_frost_touch_cd_refresh 1
execute if score @s mr_ability_hailstorm_cd matches 1.. run scoreboard players remove @s mr_ability_hailstorm_cd 1
execute if score @s mr_ability_whirlwind_cd matches 1.. run scoreboard players remove @s mr_ability_whirlwind_cd 1
execute if score @s mr_ability_blunt_cd matches 1.. run scoreboard players remove @s mr_ability_blunt_cd 1
execute if score @s mr_ability_double_tap_kill_cd matches 1.. run scoreboard players remove @s mr_ability_double_tap_kill_cd 1
execute if score @s mr_ability_contingency_cd matches 1.. run scoreboard players remove @s mr_ability_contingency_cd 1
execute if score @s mr_ability_steel_garden_cd matches 1.. run scoreboard players remove @s mr_ability_steel_garden_cd 1
execute if score @s mr_ability_null_command_cd matches 1.. run scoreboard players remove @s mr_ability_null_command_cd 1
execute if score @s mr_ability_eclipse_cd matches 1.. run scoreboard players remove @s mr_ability_eclipse_cd 1
execute if score @s mr_ability_rendezvous_cd matches 1.. run scoreboard players remove @s mr_ability_rendezvous_cd 1
execute if score @s mr_ability_trademark_cd matches 1.. run scoreboard players remove @s mr_ability_trademark_cd 1
execute if score @s mr_trap_placement_cooldown matches 1.. run scoreboard players remove @s mr_trap_placement_cooldown 1
scoreboard players remove @s mr_relic_quickcycle_progress 100
execute if score @s mr_relic_quickcycle_progress matches 100.. run function mr_b:mechanics/relic/passive/quick_cycle
