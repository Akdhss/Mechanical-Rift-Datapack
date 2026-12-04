#tp @s ~ ~ ~ ~5 ~

execute if entity @s[tag=anchor_body_main] if entity @p[predicate=mr_b:find/match_id,scores={mr_ability_rendezvous_cd=..0}] run particle electric_spark ~ ~.5 ~ 0.2 0.25 0.2 0 1 force

