# Gravéternel, animation « cleave », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1861f,-1.27993f,-0.4425f],left_rotation:[-0.0775f,-0.3103f,-0.0252f,0.9472f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8902f,-0.07463f,-1.3187f],left_rotation:[-0.8819f,0.0432f,-0.2939f,-0.366f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3859f,-0.22473f,-2.0353f],left_rotation:[-0.8515f,0.0653f,-0.2898f,-0.4322f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4519f,-3.33883f,0.1579f],left_rotation:[-0.344f,-0.1212f,-0.0136f,0.931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4606f,-3.83843f,0.2466f],left_rotation:[0.2235f,-0.1095f,0.0551f,0.967f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4988f,-4.11083f,0.2086f],left_rotation:[-0.0334f,-0.001f,-0.002f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
