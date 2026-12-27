# Rouleroc, animation « run », pose 6
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.034f,-0.70669f,-0.0078f],left_rotation:[0.812f,-0.0284f,-0.0284f,0.5822f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0315f,-0.67169f,-0.0008f],left_rotation:[0.812f,-0.0284f,-0.0284f,0.5822f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
