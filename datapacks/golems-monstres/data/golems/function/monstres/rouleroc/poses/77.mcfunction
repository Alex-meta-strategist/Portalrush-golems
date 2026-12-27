# Rouleroc, animation « run », pose 3
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0287f,-0.62872f,0.0078f],left_rotation:[0.5823f,0.0266f,-0.0267f,-0.8121f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
