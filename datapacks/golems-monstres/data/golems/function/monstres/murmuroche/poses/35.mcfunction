# Murmuroche, animation « death », pose 17
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0057f,-2.84474f,-0.128f],left_rotation:[0.6529f,-0.0248f,-0.0373f,0.7561f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0219f,-2.94544f,-0.8066f],left_rotation:[0.715f,-0.1678f,0.129f,0.6663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
