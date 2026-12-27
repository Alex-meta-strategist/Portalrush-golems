# Murmuroche, animation « idle », pose 17
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.9876f,-1.77713f,0.6848f],left_rotation:[-0.457f,-0.0674f,0.1314f,0.8771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0915f,-2.75353f,0.0589f],left_rotation:[-0.0069f,0.0022f,0.0572f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
