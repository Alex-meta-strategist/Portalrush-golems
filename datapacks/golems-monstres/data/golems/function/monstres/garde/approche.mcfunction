# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=golems.monstres.racine.crocaille] if entity @a[tag=moteur.proie,distance=..24] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=golems.monstres.racine.cognegres] if entity @a[tag=moteur.proie,distance=..20] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=golems.monstres.racine.murmuroche] if entity @a[tag=moteur.proie,distance=..28] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=golems.monstres.racine.graveternel] if entity @a[tag=moteur.proie,distance=..34] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=golems.monstres.racine.rouleroc] if entity @a[tag=moteur.proie,distance=..22] run scoreboard players set #proche moteur.var 1
