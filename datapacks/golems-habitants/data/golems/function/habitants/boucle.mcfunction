# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function golems:habitants/boucle 10t replace
execute if score #montage golems.var matches 1 run return 0
scoreboard players add #tour golems.var 1
execute if score #tour golems.var matches 10.. run scoreboard players set #tour golems.var 0
scoreboard players set #budget golems.var 3
execute store result score #difficulte golems.var run difficulty
execute unless score #difficulte golems.var matches 0 run function golems:habitants/apparitions
execute if score #tour golems.var matches 0 run function golems:habitants/absents/compter
execute if score #tour golems.var matches 1 run function golems:habitants/absents/constater
function golems:habitants/chef/surveiller
