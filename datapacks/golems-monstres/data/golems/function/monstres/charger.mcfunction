# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add golems.monstres.fin dummy
scoreboard players add #trait moteur.var 0
scoreboard players add #pil moteur.var 0
bossbar add golems:monstres/graveternel {text:"Gravéternel",color:"gold",bold:true}
bossbar set golems:monstres/graveternel name ["",{text:"Gravéternel",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set golems:monstres/graveternel color red
bossbar set golems:monstres/graveternel style notched_10
bossbar set golems:monstres/graveternel max 620
bossbar set golems:monstres/graveternel players
