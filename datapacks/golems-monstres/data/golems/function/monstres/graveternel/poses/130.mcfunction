# Gravéternel, animation « seisme », pose 22
scoreboard players set @s moteur.pose 131
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.247f,-2.86408f,1.1694f],left_rotation:[-0.466f,0.035f,-0.0271f,0.8837f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.2232f,-2.94738f,2.394f],left_rotation:[-0.1686f,0.0182f,-0.0407f,0.9847f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.2923f,-1.60868f,0.3676f],left_rotation:[-0.0658f,-0.0301f,0.0394f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1261f,-3.13088f,1.4247f],left_rotation:[-0.3387f,-0.0026f,-0.013f,0.9408f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function golems:monstres/graveternel/coup/seisme_40
