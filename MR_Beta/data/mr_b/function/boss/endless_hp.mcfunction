# macro (runs as a boss part): endless bosses gain max health per extra boss encounter. boss_hp comes from boss_check.
$attribute @s max_health modifier add boss_endless_health $(boss_hp) add_multiplied_total
