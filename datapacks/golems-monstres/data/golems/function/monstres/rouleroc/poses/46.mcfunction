# Rouleroc, animation « pounce_air », pose 5
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.55783f,-0.0315f],left_rotation:[0.6181f,0f,0f,-0.7861f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/rouleroc/saut/air
