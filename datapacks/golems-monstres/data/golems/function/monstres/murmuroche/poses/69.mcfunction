# Murmuroche, animation « pilier », pose 7
scoreboard players set @s moteur.pose 70
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-1.1733f,-0.3319f],left_rotation:[-0.2382f,0f,0f,0.9712f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.1805f,-0.6371f],left_rotation:[-0.1664f,0f,0f,0.9861f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7848f,-0.9756f,-0.4021f],left_rotation:[-0.9706f,-0.117f,0.0278f,-0.2084f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0167f,-0.1562f,-1.1166f],left_rotation:[-0.8916f,-0.1198f,-0.0036f,-0.4366f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7848f,-0.9756f,-0.4021f],left_rotation:[-0.9706f,0.117f,-0.0278f,-0.2084f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0167f,-0.1562f,-1.1166f],left_rotation:[-0.8916f,0.1198f,0.0036f,-0.4366f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.3112f,-0.721f],left_rotation:[-0.2222f,0f,0f,0.975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
