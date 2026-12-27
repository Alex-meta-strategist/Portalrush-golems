# Rouleroc, animation « pounce_prepare », pose 3
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.68809f,-0.0488f],left_rotation:[0.3074f,0f,0f,0.9516f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.67099f,-0.0935f],left_rotation:[0.7303f,0f,0f,0.6831f],scale:[1.0236f,1.0236f,1.0236f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
