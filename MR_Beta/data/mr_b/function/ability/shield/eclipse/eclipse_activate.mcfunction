clear @s potion[potion_contents={custom_color:8439583}] 1

execute if entity @s[tag=silenced] run return fail

execute if entity @s[tag=casting_domain] run return fail

tag @s remove ultimate_ready

tag @s add eclipse_used

scoreboard players set @s mr_ability_eclipse_cd 3600
 

scoreboard players set @s mr_ability_eclipse_wind_up 60

tag @s add mr_bind
execute if score @s mr_effect_bind_time matches ..60 run scoreboard players set @s mr_effect_bind_time 60
execute as @a[tag=mr_bind] store result bossbar bind_effect max run scoreboard players get @s mr_effect_bind_time

tellraw @a ["",{text:"[",bold:true,color:"dark_green"},{selector:"@s"},{text:"] ",bold:true,color:"dark_green"},{text:"\"BORN AGAIN!\"",bold:false,color:"blue"}]

playsound minecraft:block.chain.place master @a ~ ~ ~ 0.6 1.2
playsound minecraft:block.gravel.place master @a ~ ~ ~ 0.7 0.9
playsound minecraft:block.stone.place master @a ~ ~ ~ 0.5 0.8