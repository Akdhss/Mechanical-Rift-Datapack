clear @a[sort=nearest,limit=1] *[custom_data~{extract_item:true}] 1
tag @a[sort=nearest,limit=1] add deposit_cd
scoreboard players set @a[sort=nearest,limit=1] mr_obj_extract_deposit 15

scoreboard players add @s mr_obj_extract_resource 1
execute store result bossbar minecraft:obj_extract value run scoreboard players get @s mr_obj_extract_resource
execute if score @s mr_obj_extract_resource >= @s mr_obj_extract_goal run function mr_b:objective/extract/event_end

execute as @a[team=rift_party,sort=nearest,limit=1] at @s run playsound mr_b:objective/extract/extract_deposit master @s