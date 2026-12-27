# Rouleroc, animation « walk », pose 3
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0228f,-0.61121f,0.0215f],left_rotation:[0.4094f,0.0159f,-0.0275f,-0.9118f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0244f,-0.63851f,0.0022f],left_rotation:[0.4094f,0.0159f,-0.0275f,-0.9118f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
