# ============================================================================
# Enemy scale configuration (data driven). Runs on every reload, so editing the
# numbers below and running /reload is all that is needed to rebalance.
#
# All values are in thousandths (1000 = 1.0) so no float rounding is involved.
# Per difficulty ("1" Easy, "2" Normal, "3" Hard, "4" Lunatic):
#   curve : value for waves 1-5 (index 0 = wave 1)
#   step  : FLAT amount added for every wave after wave 5 (it stacks per wave)
# hp    -> max_health modifier (add_multiplied_total), e.g. 300 = +30%
# speed -> movement_speed modifier added only after wave 5, capped by speed.cap
# count -> number of enemies spawned in the wave
# event -> ticks between event rolls: base - step * ((wave - 1) / 5), never below min
# boss  -> hp_step: extra boss max health per boss encounter after the first
# ============================================================================
data modify storage mr_b:scale config set value {hp:{"1":{curve:[-300,-300,0,150,300],step:150},"2":{curve:[0,200,400,600,800],step:200},"3":{curve:[1000,1350,1700,2050,2400],step:350},"4":{curve:[1500,2000,2500,3000,3500],step:500}},speed:{"1":{step:20},"2":{step:30},"3":{step:40},"4":{step:50},cap:1000},count:{"1":{curve:[55,60,65,70,75],step:5},"2":{curve:[70,80,90,100,110],step:10},"3":{curve:[85,100,115,130,145],step:15},"4":{curve:[100,125,150,175,200],step:25}},event:{base:600,step:60,min:240},boss:{hp_step:500}}
