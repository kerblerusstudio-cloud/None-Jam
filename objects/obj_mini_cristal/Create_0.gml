// Inherit the parent event
event_inherited();
spd = 0;
lado = "A"
estatico = true;    
life = 120;
sangue = false;
passaro = false;
gato    = false;

posicao_numb = 9;

#region particulas

ball = part_type_create();
part_type_sprite(ball, s_spike, false, false, false);
part_type_speed(ball, 2, 7, -0.1, 0); 
part_type_size(ball, 1, 2, -0.05, 0); 
part_type_life(ball, 15, 25);
part_type_color1(ball, c_white);
part_type_direction(ball,0,359,1,2);

#endregion
distancia_knock = 10
dar_dano = false;