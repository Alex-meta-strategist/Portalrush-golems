# Gravéternel, animation « idle », pose 3
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.3793f,-2.70328f,1.9605f],left_rotation:[-0.2773f,0.0122f,-0.0614f,0.9587f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
