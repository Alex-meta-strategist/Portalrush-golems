# Gravéternel, animation « piliers », pose 18
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4783f,-3.03105f,-0.5913f],left_rotation:[0.1514f,-0.1326f,-0.1161f,0.9726f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7777f,-3.63975f,-0.061f],left_rotation:[0.0529f,-0.1204f,-0.1286f,0.9829f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.008f,-1.73185f,1.1614f],left_rotation:[-0.469f,-0.1373f,-0.0954f,0.8672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.444f,-2.48945f,2.3956f],left_rotation:[-0.5261f,-0.1305f,-0.1045f,0.8338f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
