# Crocaille, animation « pounce_air », pose 7
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.82518f,1.2148f],left_rotation:[0.0805f,0f,0f,0.9968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.25828f,1.0972f],left_rotation:[0.3597f,0f,0f,0.9331f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.64208f,-1.1484f],left_rotation:[-0.2187f,0f,0f,0.9758f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3125f,-0.86838f,-0.4403f],left_rotation:[0.0629f,0f,0f,-0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3125f,-0.94908f,-0.5432f],left_rotation:[0.8944f,0f,0f,0.4473f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3125f,-0.86838f,-0.4403f],left_rotation:[0.0629f,0f,0f,-0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3125f,-0.94908f,-0.5432f],left_rotation:[0.8944f,0f,0f,0.4473f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/crocaille/saut/air
