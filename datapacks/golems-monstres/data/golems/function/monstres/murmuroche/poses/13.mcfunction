# Murmuroche, animation « cast », pose 13
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.62836f,-0.0231f],left_rotation:[0.5619f,0f,0f,0.8272f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
