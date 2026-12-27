# Murmuroche, animation « death », pose 7
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0891f,-1.54544f,1.3604f],left_rotation:[0.4095f,-0.0389f,-0.0601f,0.9095f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0284f,-2.22024f,1.4207f],left_rotation:[0.4935f,-0.0372f,-0.0528f,0.8674f],scale:[0.7567f,0.7567f,0.7567f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2905f,-2.81544f,0.9391f],left_rotation:[-0.0682f,0.4486f,-0.2892f,0.8429f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2138f,-3.03394f,0.9768f],left_rotation:[-0.1109f,-0.4754f,0.2251f,0.8432f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0935f,-1.31524f,0.9823f],left_rotation:[0.3719f,-0.0183f,-0.0455f,0.927f],scale:[0.2632f,0.2632f,0.2632f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3301f,-2.95234f,-0.1345f],left_rotation:[-0.0495f,0.3156f,-0.1456f,0.9363f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2456f,-3.22694f,-0.0539f],left_rotation:[-0.4163f,0.3987f,0.4358f,0.6912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
