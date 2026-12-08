tag @s add mr_relic_unstoppable_seen
function mr_b:effect/stun/stun_expire
function mr_b:effect/silence/silence_expire
function mr_b:effect/disarm/disarm_expire
execute if score @s mr_relic_unstoppable matches 1 run scoreboard players set @s mr_relic_unstoppable_cd 1000
execute if score @s mr_relic_unstoppable matches 2 run scoreboard players set @s mr_relic_unstoppable_cd 800
execute if score @s mr_relic_unstoppable matches 3 run scoreboard players set @s mr_relic_unstoppable_cd 600
playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 0.7 1.5
title @s actionbar {text:"UNSTOPPABLE",color:"gold",bold:true}

particle minecraft:dust{color:[1.0,0.78,0.25],scale:1.5} ~ ~0.2 ~ 0.35 0.1 0.35 0.08 35 force @s
particle minecraft:dust{color:[1.0,0.95,0.72],scale:1.1} ~ ~1 ~ 0.3 0.55 0.3 0.12 30 force @s
particle minecraft:end_rod ~ ~0.8 ~ 0.25 0.5 0.25 0.08 12 force @s
particle minecraft:electric_spark ~ ~1 ~ 0.4 0.5 0.4 0.06 18 force @s

playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.65 1.6
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.8 1.4