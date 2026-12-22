
# Apply exactly one Afterburn stack using the existing Afterburn system.
execute unless entity @s[tag=mr_afterburn] store result score @s mr_effect_afterburn_max_health run attribute @s minecraft:max_health get
tag @s add mr_afterburn
scoreboard players set @s mr_effect_afterburn_time 150
execute store result bossbar afterburn_effect max run scoreboard players get @s mr_effect_afterburn_time
scoreboard players add @s mr_effect_afterburn_cd 10
function mr_b:effect/afterburn/afterburn_apply
