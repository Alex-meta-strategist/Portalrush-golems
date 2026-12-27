# Murmuroche, animation « idle », pose 20
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.7857f,-0.9595f,0.0227f],left_rotation:[-0.1173f,0.0195f,-0.1235f,0.9852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.001f,-0.2126f,0.0527f],left_rotation:[0.0193f,-0.0223f,-0.001f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0462f,-2.6592f,0.0245f],left_rotation:[-0.1242f,-0.0029f,0.0707f,0.9897f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
