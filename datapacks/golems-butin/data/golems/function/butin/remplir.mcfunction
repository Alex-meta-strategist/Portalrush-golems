# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded -122 119 42 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -122 119 54 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -122 119 48 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -102 119 56 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -44 106 39 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -44 106 43 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -32 104 86 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 51 100 39 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -29 107 93 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -70 113 99 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -69 112 -26 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 111 126 37 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 44 129 -64 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -39 107 2 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 46 122 -100 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 106 137 87 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -52 113 -121 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 46 109 -6 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -33 101 -78 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded -5 107 -137 run return run schedule function golems:butin/remplir 20t replace
execute unless loaded 9 107 -133 run return run schedule function golems:butin/remplir 20t replace
data merge block -122 119 42 {Items:[]}
setblock -122 119 42 minecraft:air
setblock -122 119 42 minecraft:chest[facing=east]{LootTable:"golems:coffres/atelier"}
data merge block -122 119 54 {Items:[]}
setblock -122 119 54 minecraft:air
setblock -122 119 54 minecraft:chest[facing=east]{LootTable:"golems:coffres/atelier"}
data merge block -122 119 48 {Items:[]}
setblock -122 119 48 minecraft:air
setblock -122 119 48 minecraft:chest[facing=east]{LootTable:"golems:coffres/tresor"}
data merge block -102 119 56 {Items:[]}
setblock -102 119 56 minecraft:air
setblock -102 119 56 minecraft:chest[facing=west]{LootTable:"golems:coffres/atelier"}
data merge block -44 106 39 {Items:[]}
setblock -44 106 39 minecraft:air
setblock -44 106 39 minecraft:chest[facing=east]{LootTable:"golems:coffres/tresor"}
data merge block -44 106 43 {Items:[]}
setblock -44 106 43 minecraft:air
setblock -44 106 43 minecraft:chest[facing=east]{LootTable:"golems:coffres/atelier"}
data merge block -32 104 86 {Items:[]}
setblock -32 104 86 minecraft:air
setblock -32 104 86 minecraft:chest[facing=east]{LootTable:"golems:coffres/atelier"}
data merge block 51 100 39 {Items:[]}
setblock 51 100 39 minecraft:air
setblock 51 100 39 minecraft:chest[facing=south]{LootTable:"golems:coffres/rocaille"}
data merge block -29 107 93 {Items:[]}
setblock -29 107 93 minecraft:air
setblock -29 107 93 minecraft:chest[facing=south]{LootTable:"golems:coffres/rocaille"}
data merge block -70 113 99 {Items:[]}
setblock -70 113 99 minecraft:air
setblock -70 113 99 minecraft:chest[facing=east]{LootTable:"golems:coffres/rocaille"}
data merge block -69 112 -26 {Items:[]}
setblock -69 112 -26 minecraft:air
setblock -69 112 -26 minecraft:chest[facing=east]{LootTable:"golems:coffres/rocaille"}
data merge block 111 126 37 {Items:[]}
setblock 111 126 37 minecraft:air
setblock 111 126 37 minecraft:chest[facing=south]{LootTable:"golems:coffres/rocaille"}
data merge block 44 129 -64 {Items:[]}
setblock 44 129 -64 minecraft:air
setblock 44 129 -64 minecraft:chest[facing=north]{LootTable:"golems:coffres/rocaille"}
data merge block -39 107 2 {Items:[]}
setblock -39 107 2 minecraft:air
setblock -39 107 2 minecraft:chest[facing=south]{LootTable:"golems:coffres/murmures"}
data merge block 46 122 -100 {Items:[]}
setblock 46 122 -100 minecraft:air
setblock 46 122 -100 minecraft:chest[facing=north]{LootTable:"golems:coffres/murmures"}
data merge block 106 137 87 {Items:[]}
setblock 106 137 87 minecraft:air
setblock 106 137 87 minecraft:chest[facing=west]{LootTable:"golems:coffres/murmures"}
data merge block -52 113 -121 {Items:[]}
setblock -52 113 -121 minecraft:air
setblock -52 113 -121 minecraft:chest[facing=east]{LootTable:"golems:coffres/murmures"}
data merge block 46 109 -6 {Items:[]}
setblock 46 109 -6 minecraft:air
setblock 46 109 -6 minecraft:chest[facing=west]{LootTable:"golems:coffres/atelier"}
data merge block -33 101 -78 {Items:[]}
setblock -33 101 -78 minecraft:air
setblock -33 101 -78 minecraft:chest[facing=east]{LootTable:"golems:coffres/atelier"}
data merge block -5 107 -137 {Items:[]}
setblock -5 107 -137 minecraft:air
setblock -5 107 -137 minecraft:chest[facing=north]{LootTable:"golems:coffres/grande_pierre"}
data merge block 9 107 -133 {Items:[]}
setblock 9 107 -133 minecraft:air
setblock 9 107 -133 minecraft:chest[facing=east]{LootTable:"golems:coffres/grande_pierre"}
forceload remove -122 42
forceload remove -122 54
forceload remove -122 48
forceload remove -102 56
forceload remove -44 39
forceload remove -44 43
forceload remove -32 86
forceload remove 51 39
forceload remove -29 93
forceload remove -70 99
forceload remove -69 -26
forceload remove 111 37
forceload remove 44 -64
forceload remove -39 2
forceload remove 46 -100
forceload remove 106 87
forceload remove -52 -121
forceload remove 46 -6
forceload remove -33 -78
forceload remove -5 -137
forceload remove 9 -133
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
