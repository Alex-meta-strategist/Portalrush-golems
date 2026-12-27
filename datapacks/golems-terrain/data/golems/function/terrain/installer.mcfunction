# Monte les bâtiments. À relancer pour réparer l'île : /function golems:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage golems.var 1
setworldspawn -4 117 134 180 0
tellraw @a {text:"Vallée des Golems : préparation...",color:"gold"}
function golems:terrain/termine
