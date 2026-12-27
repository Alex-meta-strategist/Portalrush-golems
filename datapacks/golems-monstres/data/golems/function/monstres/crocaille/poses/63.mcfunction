# Crocaille, animation « pounce_air », pose 9
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-0.70266f,1.2104f],left_rotation:[0.0182f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-1.13936f,1.1499f],left_rotation:[0.293f,0f,0f,0.9561f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/crocaille/saut/air
