execute if entity @s[tag=golems.monstres.oeuf.crocaille] run function golems:monstres/invoquer/crocaille
execute if entity @s[tag=golems.monstres.oeuf.cognegres] run function golems:monstres/invoquer/cognegres
execute if entity @s[tag=golems.monstres.oeuf.murmuroche] run function golems:monstres/invoquer/murmuroche
execute if entity @s[tag=golems.monstres.oeuf.graveternel] run function golems:monstres/invoquer/graveternel
execute if entity @s[tag=golems.monstres.oeuf.rouleroc] run function golems:monstres/invoquer/rouleroc
tag @s remove golems.monstres.oeuf
tp @s ~ -400 ~
kill @s
