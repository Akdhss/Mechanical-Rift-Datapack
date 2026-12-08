execute if score @s mr_relic_threat matches 0 if score @s mr_relic_points matches 1.. run return run function mr_b:mechanics/relic/buy/threat_1
execute if score @s mr_relic_threat matches 1 if score @s mr_relic_points matches 2.. run return run function mr_b:mechanics/relic/buy/threat_2
execute if score @s mr_relic_threat matches 2 run return run title @s actionbar {text:"Hunter's Lens is already at its maximum tier.",color:"yellow"}
title @s actionbar [{text:"Not enough Relic Points. ",color:"red",bold:true},{text:"You do not have enough points for the next tier.",color:"gray"}]
