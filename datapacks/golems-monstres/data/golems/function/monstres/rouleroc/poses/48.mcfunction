# Rouleroc, animation « pounce_air », pose 7
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.59991f,0.0251f],left_rotation:[-0.063f,0f,0f,-0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.60981f,-0.0109f],left_rotation:[-0.6484f,0f,0f,-0.7613f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/rouleroc/saut/air
