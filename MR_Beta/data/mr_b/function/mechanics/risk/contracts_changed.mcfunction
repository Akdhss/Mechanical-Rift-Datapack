# Called only when a player changes a Risk Contract in the lobby.
function mr_b:mechanics/risk/recalculate
scoreboard players add #mr_spawn mr_relic_rev 1
execute as @a[team=rift_party] run function mr_b:mechanics/relic/reset_from_risk
