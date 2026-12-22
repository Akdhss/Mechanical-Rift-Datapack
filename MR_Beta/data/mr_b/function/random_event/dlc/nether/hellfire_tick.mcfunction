# Constant-rate global cycle: 60s charge, then 60s Hellfire (bar drains).
scoreboard players add #mr_spawn mr_nether_hellfire_cycle 1
execute if score #mr_spawn mr_nether_hellfire_cycle matches 2400.. run scoreboard players set #mr_spawn mr_nether_hellfire_cycle 0
execute if score #mr_spawn mr_nether_hellfire_cycle matches ..1199 run tag @s remove hellfire_active
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 run tag @s add hellfire_active
execute if score #mr_spawn mr_nether_hellfire_cycle matches ..1199 store result bossbar hellfire value run scoreboard players get #mr_spawn mr_nether_hellfire_cycle
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 run scoreboard players operation #hellfire_value mr_nether_hellfire = #2400 mr_nether_hellfire
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 run scoreboard players operation #hellfire_value mr_nether_hellfire -= #mr_spawn mr_nether_hellfire_cycle
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 store result bossbar hellfire value run scoreboard players get #hellfire_value mr_nether_hellfire
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 run bossbar set hellfire players @a[team=rift_party]
execute if score #mr_spawn mr_nether_hellfire_cycle matches ..1199 run bossbar set hellfire players @a[team=rift_party]
execute if score #mr_spawn mr_nether_hellfire_cycle matches 1200..2399 run bossbar set hellfire name {"text":"HELLFIRE — INFERNAL AGGRESSION","bold":true,"color":"dark_red"}
execute if score #mr_spawn mr_nether_hellfire_cycle matches ..1199 run bossbar set hellfire name {"text":"HELLFIRE — BUILDING","bold":true,"color":"gold"}
