# Mark the owner only for the duration of this particle pass so other players do not see it.

execute if score @s mr_relic_threat matches 1 at @s as @e[team=rift_enemy,distance=..4] at @s run effect give @s glowing 1 0 true
execute if score @s mr_relic_threat matches 2.. at @s as @e[team=rift_enemy,distance=..8] at @s run effect give @s glowing 1 0 true

