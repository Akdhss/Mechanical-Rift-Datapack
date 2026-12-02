# One-time read at the start of a draw. (Old version ran these 3 item checks every tick.)
scoreboard players set @s mr_bow_type 0
execute if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/bow/sonic_boom/sonic_boom"}]] run scoreboard players set @s mr_bow_type 1
execute if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/bow/debilitation/debilitation"}]] run scoreboard players set @s mr_bow_type 2
execute if items entity @s weapon.mainhand *[enchantments~[{enchantments:"mr_b:weapon/bow/aetherline/aetherline"}]] run scoreboard players set @s mr_bow_type 3

# hook: add your own start-of-draw behaviour by adding a function to this tag
function #mr_b:bow/on_start_charging
