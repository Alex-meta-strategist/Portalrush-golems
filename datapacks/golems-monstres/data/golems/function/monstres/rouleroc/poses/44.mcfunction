# Rouleroc, animation « pounce_air », pose 3
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.60045f,-0.0876f],left_rotation:[0.9847f,0f,0f,-0.1743f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.60085f,-0.0327f],left_rotation:[0.6839f,0f,0f,-0.7295f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/rouleroc/saut/air
