# Un habitant trop loin des joueurs est retiré : il réapparaîtra à son poste (appelé par #gardes:libere).
execute unless entity @s[tag=golems.habitant] run return 0
execute store result storage golems:tmp n int 1 run scoreboard players get @s gardes.poste
data modify storage golems:tmp etat set value 0
function golems:habitants/noter with storage golems:tmp
