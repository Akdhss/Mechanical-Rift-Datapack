# warn-off-file execute-group
# warn-off-file target-selector-no-dimension
# warn-off-file target-selector-no-type

tag @s add set_up_done

summon marker ~ ~ ~ {CustomName:"trademark",Tags:["unarmed_trap","delayed_trap","trap","trademark_new"]}

execute as @e[tag=trademark_new] at @s if block ~ ~-.5 ~ air run function mr_b:ability/trap/trap_ground

execute as @e[tag=trademark_new] at @s run function mr_b:ability/trap/trademark/body_create

tag @e[tag=trademark_new] remove trademark_new