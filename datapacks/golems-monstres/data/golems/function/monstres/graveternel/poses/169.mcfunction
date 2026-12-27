# Gravéternel, animation « walk », pose 13
scoreboard players set @s moteur.pose 170
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3849f,-2.84409f,0.9507f],left_rotation:[-0.4377f,0.0523f,-0.0511f,0.8962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.422f,-3.06029f,0.3187f],left_rotation:[-0.1314f,-0.0244f,0.0824f,0.9876f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5135f,-3.91989f,0.0829f],left_rotation:[0.2131f,-0.0001f,0.0235f,0.9767f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4597f,-3.29649f,0.2478f],left_rotation:[-0.4196f,-0.0181f,0.0263f,0.9072f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4854f,-3.69339f,0.271f],left_rotation:[0.4269f,0.0087f,0.0311f,0.9037f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
