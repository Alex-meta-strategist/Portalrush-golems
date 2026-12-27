# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=golems.monstres.racine.crocaille] run return run function golems:monstres/crocaille/jouer_pose with storage moteur:tmp
execute if entity @s[tag=golems.monstres.racine.cognegres] run return run function golems:monstres/cognegres/jouer_pose with storage moteur:tmp
execute if entity @s[tag=golems.monstres.racine.murmuroche] run return run function golems:monstres/murmuroche/jouer_pose with storage moteur:tmp
execute if entity @s[tag=golems.monstres.racine.graveternel] run return run function golems:monstres/graveternel/jouer_pose with storage moteur:tmp
execute if entity @s[tag=golems.monstres.racine.rouleroc] run return run function golems:monstres/rouleroc/jouer_pose with storage moteur:tmp
