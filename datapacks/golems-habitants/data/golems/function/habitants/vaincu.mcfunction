# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=golems.habitant] run return 0
execute store result storage golems:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte golems.var run difficulty
data modify storage golems:tmp etat set value 2
execute if score #difficulte golems.var matches 0 run data modify storage golems:tmp etat set value 0
function golems:habitants/noter with storage golems:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte golems.var matches 0 run function golems:habitants/chef/victoire
