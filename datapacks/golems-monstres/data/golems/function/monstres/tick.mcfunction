# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=golems.monstres.oeuf] at @s run function golems:monstres/oeufs/eclore
execute if score #trait moteur.var >= #t moteur.var as @e[type=minecraft:snowball,tag=golems.monstres.trait] at @s run function golems:monstres/murmuroche/pouvoir/trait_vol
execute if score #pil moteur.var >= #t moteur.var as @e[type=minecraft:marker,tag=golems.monstres.pilier] at @s run function golems:monstres/murmuroche/pouvoir/pilier_attendre
