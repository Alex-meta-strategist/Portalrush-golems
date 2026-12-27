# Au chargement du monde ou après /reload.
scoreboard objectives add golems.armes.var dummy
# clics droits avec le bâton (qui est, pour le jeu, une carotte sur un bâton)
scoreboard objectives add golems.armes.clic minecraft.used:minecraft.carrot_on_a_stick
# instant du prochain pouvoir possible, puis de la prochaine onde ou du prochain éclat
scoreboard objectives add golems.armes.pouvoir dummy
scoreboard objectives add golems.armes.onde dummy
# coups portés avec la Lame Gravée, et identité du lanceur d'un éclat
scoreboard objectives add golems.armes.coups dummy
scoreboard objectives add golems.armes.lanceur dummy
scoreboard players add #t golems.armes.var 0
scoreboard players add #tirs golems.armes.var 0
# les directions sont calculées avec un repère posé en 0 0 0 : ce tronçon doit rester chargé
forceload add -1 -1 0 0
