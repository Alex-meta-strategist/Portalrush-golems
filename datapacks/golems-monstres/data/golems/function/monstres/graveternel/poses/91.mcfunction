# Gravéternel, animation « piliers », pose 6
scoreboard players set @s moteur.pose 92
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0827f,-1.71087f,0.7172f],left_rotation:[-0.2533f,0.0344f,0.1869f,0.9485f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6821f,-2.03567f,1.7107f],left_rotation:[-0.8463f,-0.1062f,0.1579f,0.4976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.958f,-1.04047f,2.1891f],left_rotation:[-0.7244f,-0.071f,0.1765f,0.6626f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.6607f,-0.35947f,2.293f],left_rotation:[-0.7045f,-0.0581f,0.1678f,0.6871f],scale:[1.1471f,1.1471f,1.1471f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8042f,-0.07377f,2.1499f],left_rotation:[-0.7045f,-0.0581f,0.1678f,0.6871f],scale:[1.1471f,1.1471f,1.1471f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.5247f,-2.01077f,0.9711f],left_rotation:[-0.8811f,0.2059f,0.1036f,0.4129f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
