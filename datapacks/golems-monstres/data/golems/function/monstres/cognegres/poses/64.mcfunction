# Cognegrès, animation « slam », pose 5
scoreboard players set @s moteur.pose 65
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.87405f,-0.3456f],left_rotation:[-0.1185f,0f,0f,0.993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.59745f,-0.062f],left_rotation:[-0.1218f,0f,0f,0.9926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8426f,-0.76745f,-0.292f],left_rotation:[-0.9932f,-0.1128f,0.0265f,0.0131f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0321f,0.34035f,-0.4849f],left_rotation:[-0.9514f,-0.116f,-0.0082f,-0.2852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.1926f,-0.19285f,0.0057f],left_rotation:[-0.9891f,-0.1217f,0.0068f,-0.0821f],scale:[1.15f,1.15f,1.15f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8426f,-0.76745f,-0.292f],left_rotation:[-0.9932f,0.1128f,-0.0265f,0.0131f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0321f,0.34035f,-0.4849f],left_rotation:[-0.9514f,0.116f,0.0082f,-0.2852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.1926f,-0.19285f,0.0057f],left_rotation:[-0.9891f,0.1217f,-0.0068f,-0.0821f],scale:[1.15f,1.15f,1.15f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
