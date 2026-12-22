execute if score #count mr_boss_tmp matches 1 run title @a[team=rift_party] title {text:"-- BOSS --",bold:true,color:"dark_red"}
execute if score #count mr_boss_tmp matches 2.. run title @a[team=rift_party] title {text:"-- BOSSES --",bold:true,color:"dark_red"}
execute as @e[team=rift_party] at @s run function mr_b:sfx/event_start
execute if score #count mr_boss_tmp matches 1 if score #pick mr_boss_tmp matches 1 run title @a[team=rift_party] subtitle {text:"-- [ THE CAPTAIN ] --",bold:true,color:"gold"}
execute if score #count mr_boss_tmp matches 1 if score #pick mr_boss_tmp matches 2 run title @a[team=rift_party] subtitle {text:"-- [ THE FALLEN ] --",bold:true,color:"gold"}
execute if score #count mr_boss_tmp matches 2.. run title @a[team=rift_party] subtitle {text:"-- [ THE CAPTAIN ] & [ THE FALLEN ] --",bold:true,color:"gold"}
