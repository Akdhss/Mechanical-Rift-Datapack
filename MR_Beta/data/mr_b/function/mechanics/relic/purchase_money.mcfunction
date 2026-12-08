# Purchase the next Additional Starting Money tier. Tier costs are 1, 2, then 3 Relic Points.
execute if score @s mr_relic_money matches 0 if score @s mr_relic_points matches 1.. run return run function mr_b:mechanics/relic/buy/money_1
execute if score @s mr_relic_money matches 1 if score @s mr_relic_points matches 2.. run return run function mr_b:mechanics/relic/buy/money_2
execute if score @s mr_relic_money matches 2 if score @s mr_relic_points matches 3.. run return run function mr_b:mechanics/relic/buy/money_3
execute if score @s mr_relic_money matches 3 run return run title @s actionbar {text:"Golden Touch is already at Tier III.",color:"yellow"}
title @s actionbar [{text:"Not enough Relic Points. ",color:"red",bold:true},{text:"You need 1, 2, or 3 points for the next tier.",color:"gray"}]
