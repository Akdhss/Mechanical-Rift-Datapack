# Mark the owner only for the duration of this particle pass so other players do not see it.
tag @s add mr_relic_threat_viewer
execute if score @s mr_relic_threat matches 1 at @s as @e[team=rift_enemy,distance=..4] at @s run particle minecraft:glow ~ ~1 ~ 0.25 0.55 0.25 0 6 force @a[tag=mr_relic_threat_viewer]
execute if score @s mr_relic_threat matches 2.. at @s as @e[team=rift_enemy,distance=..8] at @s run particle minecraft:glow ~ ~1 ~ 0.25 0.55 0.25 0 6 force @a[tag=mr_relic_threat_viewer]
tag @s remove mr_relic_threat_viewer
