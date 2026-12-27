# Gravéternel, animation « sweep », pose 5
scoreboard players set @s moteur.pose 140
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.313f,-1.35369f,0.0044f],left_rotation:[0.0856f,-0.5784f,0.0611f,0.8089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7604f,-1.49659f,-1.1976f],left_rotation:[-0.0771f,-0.3861f,-0.7179f,0.5741f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.2076f,-1.29169f,-1.5894f],left_rotation:[-0.2226f,-0.1866f,-0.7933f,0.535f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.9426f,-0.60409f,-1.0734f],left_rotation:[-0.1065f,-0.3475f,-0.7372f,0.5696f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-2.8239f,0.41831f,-0.5787f],left_rotation:[-0.0971f,-0.3228f,-0.765f,0.5488f],scale:[1.14f,1.14f,1.14f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0885f,-1.65939f,1.23f],left_rotation:[-0.1533f,-0.5239f,-0.202f,0.8132f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0085f,-2.53869f,1.4032f],left_rotation:[-0.4828f,-0.3902f,-0.404f,0.6719f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
