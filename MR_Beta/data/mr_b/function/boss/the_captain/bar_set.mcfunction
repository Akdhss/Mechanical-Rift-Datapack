$execute store result bossbar minecraft:boss_$(id) value run data get entity @s Health
$execute store result bossbar minecraft:boss_$(id) max run attribute @s max_health get
$bossbar set minecraft:boss_$(id) name [{"text":"The Captain: "},{"score":{"name":"@s","objective":"mr_boss_hp"}},{"text":" HP"}]
