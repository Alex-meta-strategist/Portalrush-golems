# Rouleroc. Lance l'animation « coup_de_boule ».
scoreboard players set @s moteur.anim 3
scoreboard players operation @s moteur.suite = #t moteur.var
function golems:monstres/rouleroc/poses/1
