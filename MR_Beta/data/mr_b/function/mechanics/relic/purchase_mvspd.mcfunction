# Purchase the next Additional MVSPD tier. Tier costs are 1, 2, then 3 Relic Points.
execute if score @s mr_relic_mvspd matches 0 if score @s mr_relic_points matches 1.. run return run function mr_b:mechanics/relic/buy/mvspd_1
execute if score @s mr_relic_mvspd matches 1 if score @s mr_relic_points matches 2.. run return run function mr_b:mechanics/relic/buy/mvspd_2
execute if score @s mr_relic_mvspd matches 2 if score @s mr_relic_points matches 3.. run return run function mr_b:mechanics/relic/buy/mvspd_3
execute if score @s mr_relic_mvspd matches 3 run return run title @s actionbar {text:"Windrunner's Spurs is already at Tier III.",color:"yellow"}
title @s actionbar [{text:"Not enough Relic Points. ",color:"red",bold:true},{text:"You need 1, 2, or 3 points for the next tier.",color:"gray"}]
