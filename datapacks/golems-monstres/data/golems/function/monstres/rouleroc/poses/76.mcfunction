# Rouleroc, animation « run », pose 2
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0068f,-0.65993f,-0.0391f],left_rotation:[0.9867f,0.0062f,0.0057f,-0.1624f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0245f,-0.59893f,-0.0026f],left_rotation:[0.8618f,0.026f,-0.0056f,-0.5065f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
