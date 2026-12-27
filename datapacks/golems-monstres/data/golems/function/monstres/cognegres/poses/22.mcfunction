# Cognegrès, animation « death », pose 22
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2966f,-2.29437f,0.0409f],left_rotation:[-0.4849f,-0.0006f,0.0599f,-0.8725f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3177f,-2.32477f,-0.2601f],left_rotation:[-0.8469f,0.0285f,0.0527f,-0.5284f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2856f,-2.32607f,0.0308f],left_rotation:[0.5422f,-0.047f,-0.0098f,0.8389f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3065f,-2.32967f,-0.2786f],left_rotation:[0.8593f,-0.0465f,0.0122f,0.5092f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
