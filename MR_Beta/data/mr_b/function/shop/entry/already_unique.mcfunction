tag @s add failed_purchase
title @s actionbar {text:"-- You can only own one copy of this item --",color:"red"}
execute at @s run function mr_b:sfx/item_fail
