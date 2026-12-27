# Rouleroc, animation « idle », pose 5
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0.0002f,-0.58065f,0.0031f],left_rotation:[0.0039f,0.0387f,-0.0223f,0.999f],scale:[1.0043f,1.0043f,1.0043f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.7347f,-0.67145f,0.1143f],left_rotation:[-0.046f,0.0024f,-0.0523f,0.9976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.7386f,-0.65875f,0.114f],left_rotation:[-0.0454f,-0.0027f,0.0618f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
