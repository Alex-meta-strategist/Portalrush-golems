# Crocaille, animation « walk », pose 10
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.313f,-1.07599f,0.2017f],left_rotation:[-0.3462f,-0.044f,0.0137f,0.937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3129f,-1.17789f,0.3002f],left_rotation:[0.0997f,-0.0007f,0.0004f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1236f,-0.63869f,-1.2171f],left_rotation:[0.0708f,-0.3035f,0.0259f,0.9498f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3112f,-1.27109f,-0.407f],left_rotation:[-0.255f,-0.0011f,-0.0004f,0.967f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3114f,-1.36529f,-0.3495f],left_rotation:[-0.1002f,-0.0011f,-0.0001f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3142f,-1.24209f,-0.7779f],left_rotation:[-0.0959f,-0.0008f,0.0002f,0.9954f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
