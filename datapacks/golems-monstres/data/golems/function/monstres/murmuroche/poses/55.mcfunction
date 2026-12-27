# Murmuroche, animation « idle », pose 16
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.012f,-1.33694f,-0.0027f],left_rotation:[-0.0035f,0f,0.0099f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.0043f,-0.29194f,0.0499f],left_rotation:[-0.0116f,0.0372f,0.0101f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.7776f,-1.11374f,-0.013f],left_rotation:[-0.1598f,0.0126f,-0.0889f,0.9831f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.7913f,-1.07414f,-0.006f],left_rotation:[-0.1303f,-0.0185f,0.1469f,0.9804f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0292f,-2.04914f,0.0054f],left_rotation:[-0.0136f,-0.0001f,0.0199f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.05f,-2.41644f,0.0267f],left_rotation:[-0.0588f,-0.0007f,0.0444f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
