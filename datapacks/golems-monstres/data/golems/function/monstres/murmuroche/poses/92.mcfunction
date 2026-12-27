# Murmuroche, animation « souffle », pose 10
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8534f,-1.02986f,0.2926f],left_rotation:[-0.216f,0.0533f,-0.0725f,0.9722f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7553f,-1.71436f,1.3496f],left_rotation:[-0.5077f,0.0606f,-0.0382f,0.8586f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8199f,-1.02756f,-0.1263f],left_rotation:[-0.2124f,0.0774f,0.1405f,0.9639f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2906f,-1.67556f,0.7731f],left_rotation:[-0.5456f,0.0166f,0.1677f,0.8209f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0068f,-0.32236f,0.1581f],left_rotation:[0.0415f,0.1128f,0.0003f,0.9928f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.73746f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
