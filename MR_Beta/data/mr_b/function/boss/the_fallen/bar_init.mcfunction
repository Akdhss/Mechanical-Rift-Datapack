# macro: id = boss slot
$bossbar set minecraft:boss_$(id) name [{"text":"Fallen","bold":true,"color":"dark_gray"}]
$bossbar set minecraft:boss_$(id) color white
$bossbar set minecraft:boss_$(id) players @a[team=rift_party]
$bossbar set minecraft:boss_ab_$(id) color blue
$bossbar set minecraft:boss_ab_$(id) max 200
$bossbar set minecraft:boss_ab_$(id) players @a[team=rift_party]
