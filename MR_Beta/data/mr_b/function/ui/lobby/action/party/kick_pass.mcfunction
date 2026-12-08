tellraw @a[team=rift_party] ["",{"text":"\n"},{"text":"[ KICK VOTE PASSED ] ","color":"red","bold":true},{"selector":"@a[tag=party_kick_target,limit=1]"},{"text":" has been removed from the party."},{"text":"\n"},]
execute as @a[team=rift_party,tag=party_kick_target] run function mr_b:ui/lobby/action/party/kick_remove
function mr_b:ui/lobby/action/party/kick_cleanup
