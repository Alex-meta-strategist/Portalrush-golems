# Gravéternel, animation « seisme », pose 19
scoreboard players set @s moteur.pose 128
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.89731f,1.1664f],left_rotation:[0.3238f,0f,0f,0.9461f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.288f,-3.33371f,3.7497f],left_rotation:[0.1926f,-0.034f,0.0679f,0.9783f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2427f,-2.90221f,2.4768f],left_rotation:[-0.5697f,0.1176f,-0.0368f,0.8126f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.505f,-4.18341f,0.0133f],left_rotation:[0.0163f,0f,0.0002f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-3.45931f,0.5384f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
