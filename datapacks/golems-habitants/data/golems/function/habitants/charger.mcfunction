# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add golems.var dummy
scoreboard objectives add golems.etat dummy
scoreboard objectives add golems.absent dummy
execute unless score #peuplee golems.var matches 1 run function golems:habitants/tous_presents
schedule function golems:habitants/boucle 2s replace
