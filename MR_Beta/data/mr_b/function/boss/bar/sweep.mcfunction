# Hide the bars of slots whose boss no longer exists (runs while any boss is alive).
execute unless entity @e[tag=boss,scores={mr_boss_id=1}] run bossbar set minecraft:boss_1 players
execute unless entity @e[tag=boss,scores={mr_boss_id=2}] run bossbar set minecraft:boss_2 players
execute unless entity @e[tag=boss,scores={mr_boss_id=3}] run bossbar set minecraft:boss_3 players
execute unless entity @e[tag=boss,scores={mr_boss_id=4}] run bossbar set minecraft:boss_4 players
execute unless entity @e[tag=boss,tag=fallen,scores={mr_boss_id=1}] run bossbar set minecraft:boss_ab_1 players
execute unless entity @e[tag=boss,tag=fallen,scores={mr_boss_id=2}] run bossbar set minecraft:boss_ab_2 players
execute unless entity @e[tag=boss,tag=fallen,scores={mr_boss_id=3}] run bossbar set minecraft:boss_ab_3 players
execute unless entity @e[tag=boss,tag=fallen,scores={mr_boss_id=4}] run bossbar set minecraft:boss_ab_4 players
