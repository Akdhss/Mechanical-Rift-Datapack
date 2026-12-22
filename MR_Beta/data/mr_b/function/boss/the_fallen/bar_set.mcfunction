$execute store result bossbar minecraft:boss_$(id) value run data get entity @s Health
$execute store result bossbar minecraft:boss_$(id) max run attribute @s max_health get
$bossbar set minecraft:boss_$(id) name [{"text":"The Fallen: "},{"score":{"name":"@s","objective":"mr_boss_hp"}},{"text":" HP"}]
$execute store result bossbar minecraft:boss_ab_$(id) value run scoreboard players get @s mr_fallen_skill_cd
