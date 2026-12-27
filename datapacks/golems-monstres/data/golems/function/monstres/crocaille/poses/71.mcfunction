# Crocaille, animation « pounce_land », pose 7
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0808f,-0.73778f,1.2471f],left_rotation:[0.0595f,0.0994f,0.0501f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1139f,-1.03708f,1.2395f],left_rotation:[0.0591f,0.0994f,0.0502f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
