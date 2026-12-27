# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
execute unless score #installe golems.var matches 1 run execute as @a run function golems:depart
# la première fois, les coffres sont posés et remplis
execute unless score #installe golems.var matches 1 run function golems:butin/reinitialiser
scoreboard players set #installe golems.var 1
scoreboard players set #montage golems.var 0
tellraw @a {text:"Vallée des Golems est prête.",color:"green"}
