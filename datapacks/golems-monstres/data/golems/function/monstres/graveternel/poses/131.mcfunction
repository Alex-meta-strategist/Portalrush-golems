# Gravéternel, animation « seisme », pose 23
scoreboard players set @s moteur.pose 132
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.22667f,0.141f],left_rotation:[0.0634f,0f,0f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.297f,-1.51397f,0.1798f],left_rotation:[-0.0354f,0.0215f,-0.0708f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3016f,-3.13347f,0.7728f],left_rotation:[-0.2155f,-0.0316f,0.0407f,0.9752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
