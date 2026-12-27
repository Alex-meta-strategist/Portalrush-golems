# Cognegrès, animation « idle », pose 3
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.962f,-1.93042f,0.2139f],left_rotation:[-0.1102f,-0.0279f,0.102f,0.9883f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
