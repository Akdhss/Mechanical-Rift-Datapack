execute if score @s mr_relic_quickcycle matches 0 if score @s mr_relic_points matches 1.. run return run function mr_b:mechanics/relic/buy/quickcycle_1
execute if score @s mr_relic_quickcycle matches 1 if score @s mr_relic_points matches 2.. run return run function mr_b:mechanics/relic/buy/quickcycle_2
execute if score @s mr_relic_quickcycle matches 2 if score @s mr_relic_points matches 3.. run return run function mr_b:mechanics/relic/buy/quickcycle_3
execute if score @s mr_relic_quickcycle matches 3 run return run title @s actionbar {text:"Clockwork Hourglass is already at its maximum tier.",color:"yellow"}
title @s actionbar [{text:"Not enough Relic Points. ",color:"red",bold:true},{text:"You do not have enough points for the next tier.",color:"gray"}]
