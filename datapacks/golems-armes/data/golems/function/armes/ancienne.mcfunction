# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:griffe_crocaille"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/griffe_crocaille",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:pique_menhir"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/pique_menhir",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:poing_cognegres"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/poing_cognegres",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:baton_murmurant"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/baton_murmurant",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:lame_gravee"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/lame_gravee",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:marteau_graveternel"}] run return run function affinites:bonus/ancienne {arme:"golems:armes/marteau_graveternel",niveau:1}
