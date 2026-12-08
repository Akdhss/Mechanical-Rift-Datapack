# Remove only the Relic Shop's stat modifiers that were actually purchased.

tag @s remove mr_relic_clear_check

execute if score @s mr_relic_hp matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_mvspd matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_damage matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_money matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_threat matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_unstoppable matches 1.. run tag @s add mr_relic_clear_check
execute if score @s mr_relic_quickcycle matches 1.. run tag @s add mr_relic_clear_check

execute if entity @s[tag=mr_relic_clear_check] run function mr_b:mechanics/relic/clear/apply

tag @s remove mr_relic_clear_check

