# Cognegrès, animation « walk », pose 6
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2837f,-2.50809f,0.3472f],left_rotation:[-0.0611f,-0.0005f,-0.0007f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
