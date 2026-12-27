# Murmuroche. Grognement au repos, puis tirage du prochain.
execute store result score @s moteur.bruit run random value 120..280
scoreboard players operation @s moteur.bruit += #t moteur.var
playsound minecraft:block.amethyst_block.chime hostile @a[distance=..48] ~ ~ ~ 1.4 0.5
