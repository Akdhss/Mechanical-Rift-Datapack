execute if score @s mr_relic_unstoppable matches 0 if score @s mr_relic_points matches 1.. run return run function mr_b:mechanics/relic/buy/unstoppable_1
execute if score @s mr_relic_unstoppable matches 1 if score @s mr_relic_points matches 2.. run return run function mr_b:mechanics/relic/buy/unstoppable_2
execute if score @s mr_relic_unstoppable matches 2 if score @s mr_relic_points matches 3.. run return run function mr_b:mechanics/relic/buy/unstoppable_3
execute if score @s mr_relic_unstoppable matches 3 run return run title @s actionbar {text:"Unbroken Sigil is already at its maximum tier.",color:"yellow"}
title @s actionbar [{text:"Not enough Relic Points. ",color:"red",bold:true},{text:"You do not have enough points for the next tier.",color:"gray"}]
