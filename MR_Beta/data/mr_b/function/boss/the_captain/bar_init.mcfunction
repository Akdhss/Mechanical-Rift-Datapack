# macro: id = boss slot
$bossbar set minecraft:boss_$(id) name [{"text":"The Captain","bold":true,"color":"dark_red"}]
$bossbar set minecraft:boss_$(id) color red
$bossbar set minecraft:boss_$(id) players @a[team=rift_party]
