# Bow engine objectives (see README_CHANGES.md)
scoreboard objectives add mr_bow_ticks dummy
scoreboard objectives add mr_bow_last dummy
scoreboard objectives add mr_bow_type dummy

# Charged-shot definitions. One entry per enchantment; mr_b:bow/shot/_ reads these through macros.
#   cd     - cooldown scoreboard
#   ticks  - cooldown length
#   tag    - temporary tag put on the shooter so collision functions can use "damage ... by @a[tag=...]"
#   laser  - raycast function (runs as the shooter, anchored at the eyes)
#   sfx    - fire sound function
#   name   - shown in the cooldown actionbar
data modify storage mr_b:bow defs set value {\
    sonic_boom:{cd:"mr_enchant_sonic_time",ticks:240,tag:"sonic_fire",laser:"mr_b:enchant/bow/sonic_boom/sonic_laser",sfx:"mr_b:bow/shot/sfx/sonic_boom",name:"Sonic Boom"},\
    debilitation:{cd:"mr_enchant_debil_time",ticks:240,tag:"debil_fire",laser:"mr_b:enchant/bow/debilitation/debilitation_laser",sfx:"mr_b:bow/shot/sfx/debilitation",name:"Debilitation"},\
    aetherline:{cd:"mr_enchant_aether_time",ticks:280,tag:"aether_fire",laser:"mr_b:enchant/bow/aetherline/aetherline_laser",sfx:"mr_b:bow/shot/sfx/aetherline",name:"Aetherline"}\
}
