# Runs as the damaged player.
# Do not refresh an existing Silence effect.
execute if entity @s[tag=silenced] run return 0

tag @s add silenced
scoreboard players set @s mr_effect_silence_time 80
execute store result bossbar silence_effect max run scoreboard players get @s mr_effect_silence_time

particle minecraft:witch ~ ~1 ~ 0.45 0.7 0.45 0.05 18
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.7 0.8
title @s actionbar {"text":"[ SILENCED ]","color":"dark_purple","bold":true}
