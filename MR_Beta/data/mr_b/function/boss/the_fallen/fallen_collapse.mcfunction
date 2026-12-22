effect give @s resistance 8000 4 true
effect give @s slowness 8000 255 true

tellraw @a ["",{text:"[ The Fallen ]  ",bold:true,color:"blue",font:"minecraft:default"},{text:"...",bold:true,color:"blue",font:"minecraft:illageralt"},{text:"  (...)",bold:true,color:"blue",font:"minecraft:default"}]
data merge entity @s {NoAI:1b}

#stopsound @a master mr_b:enemy/boss/fallen/hurt
execute as @a run playsound mr_b:enemy/boss/fallen/laugh master @s ~ ~ ~ .5 .8
execute as @a run playsound mr_b:enemy/boss/fallen/revive master @s ~ ~ ~ .9 .75

tag @s remove collapse_ready
tag @s add collapsing
scoreboard players set @s mr_fallen_collapse_cd 0
summon marker ~ ~ ~ {Tags:["mr_delayed_timer","mr_timer_fallen_lines","mr_timer_unset"]}
execute as @e[tag=mr_timer_fallen_lines,tag=mr_timer_unset] run scoreboard players set @s mr_timer 40
scoreboard players operation @e[tag=mr_timer_fallen_lines,tag=mr_timer_unset] mr_boss_id = @s mr_boss_id
tag @e[tag=mr_timer_fallen_lines,tag=mr_timer_unset] remove mr_timer_unset