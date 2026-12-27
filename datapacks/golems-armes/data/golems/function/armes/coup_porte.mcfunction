# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only golems:armes/coup_porte
execute if score @s golems.armes.pouvoir > #t golems.armes.var run return 0
scoreboard players operation @s golems.armes.pouvoir = #t golems.armes.var
scoreboard players add @s golems.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:griffe_crocaille"}] run return run function golems:armes/pouvoir/griffe_crocaille
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:poing_cognegres"}] run return run function golems:armes/pouvoir/poing_cognegres
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:lame_gravee"}] run return run function golems:armes/pouvoir/lame_gravee
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:marteau_graveternel"}] run return run function golems:armes/pouvoir/marteau_graveternel
