tellraw @s ["",{text:"Vallée des Golems  ",color:"gold"},{text:"[Aller au départ]",color:"green",click_event:{action:"run_command",command:"/function golems:depart"}}," ",{text:"[Tout remettre à neuf]",color:"light_purple",click_event:{action:"run_command",command:"/function golems:reinitialiser"}}]
function #golems:menu
