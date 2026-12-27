# Installe un monstre endormi à son poste.  Arguments : n (numéro du poste), monstre (son dossier)
$scoreboard players set #p$(n) golems.etat 1
$scoreboard players set #p$(n) golems.absent 0
$scoreboard players set #poste moteur.var $(n)
scoreboard players remove #budget golems.var 1
$function gardes:placer {monstre:"$(monstre)"}
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add golems.habitant
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add golems.v2
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau,tag=golems.monstres.racine.graveternel] add gardes.chef
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] remove gardes.nouveau
