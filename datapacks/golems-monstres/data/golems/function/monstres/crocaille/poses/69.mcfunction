# Crocaille, animation « pounce_land », pose 5
scoreboard players set @s moteur.pose 70
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0289f,-0.9279f,1.2695f],left_rotation:[0.1328f,0.0378f,0.0285f,0.99f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0451f,-1.2228f,1.2272f],left_rotation:[0.1234f,0.0369f,0.0299f,0.9912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-0.8491f,-1.1246f],left_rotation:[-0.2754f,0f,0f,0.9613f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
