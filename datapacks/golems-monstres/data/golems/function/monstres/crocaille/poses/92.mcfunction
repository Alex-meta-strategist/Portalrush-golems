# Crocaille, animation « walk », pose 3
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3381f,-0.92636f,0.2923f],left_rotation:[0.2221f,0.021f,-0.0362f,0.9741f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3186f,-1.23136f,0.2711f],left_rotation:[-0.1714f,0.0333f,-0.0254f,0.9843f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3132f,-1.35676f,0.3209f],left_rotation:[0.0074f,0.0006f,0.0009f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3095f,-1.07886f,-0.3656f],left_rotation:[0.4219f,-0.0178f,-0.0074f,0.9064f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
