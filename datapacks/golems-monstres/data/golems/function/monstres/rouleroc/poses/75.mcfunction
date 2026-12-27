# Rouleroc, animation « run », pose 1
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0272f,-0.69894f,0f],left_rotation:[0.7067f,-0.0247f,-0.0247f,0.7067f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0252f,-0.67094f,0f],left_rotation:[0.7067f,-0.0247f,-0.0247f,0.7067f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.299f,-0.55464f,0.0312f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2621f,-0.59384f,0.0312f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2188f,-0.81144f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2188f,-0.81144f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
