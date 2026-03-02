global.lado = 1
globalvar  dt;
dt = 0;
global.morto = false;
global.tela_cheia = false;
global.timescale = 1;

globalvar debug;

global.estado = "Camera";
debug = false;
function sleep(_ms) {
    var tt = current_time + _ms;
    while (current_time < tt) { /* loop */ }
}   


function _wave(_from, _to, _duration, _offset=0){

var _a4 = (_to - _from) * 0.5;
return _from + _a4 + sin((((current_time* 0.001) + _duration * _offset) / _duration) * (pi*2)) * _a4;
}
    
function draw_text_dual_transformed(_x, _y, _text, _scale,_color = c_black, _color2 = c_white) 
    {
        draw_set_halign(fa_center)
        draw_set_valign(fa_middle)
        draw_set_colour(_color) 
        draw_text_transformed(_x, _y, _text, _scale * 1.01, _scale * 1.01, 0)
        draw_set_colour(_color2)
        draw_text_transformed(_x, _y + 1, _text, _scale, _scale, 0) 
        draw_set_colour(c_white)
        draw_set_halign(-1)
        draw_set_valign(-1)
    }
    
    
    
    //@function create_particle(xmin, xmax, ymin, ymax, ps_shape, ps_distr, particle, number of particles)
function create_particle(_xmin, _xmax, _ymin, _ymax, _ps_shape, _ps_distr, _part, _numb) {
    part_emitter_region(global.system, global.emitter, _xmin, _xmax, _ymin, _ymax, _ps_shape, _ps_distr);
    part_emitter_burst(global.system, global.emitter, _part, _numb);
}

    
function part_tiro()
    {
        
        foam = part_type_create();
        part_type_sprite(foam, s_foam, false, false, false);
        part_type_speed(foam, 2, 4.4, -0.08, 0);
        part_type_size(foam, 1, 1, -0.02, 0);
        part_type_life(foam, 30, 40);
        part_type_color1(foam,c_red)
        
        foam2 = part_type_create();
        part_type_sprite(foam2, s_foam, false, false, false);
        part_type_speed(foam2, 0.2, 0.4, 0, 0);
        part_type_direction(foam2, 0, 359, 0, 0);
        part_type_size(foam2, 1, 1, -0.02, 0);
        part_type_life(foam2, 30, 40);
        part_type_color1(foam2,c_red)
        
        spike = part_type_create();
        part_type_sprite(spike, s_spike, false, false, false);
        part_type_speed(spike, 0, 0, -0.18, 0);
        part_type_size_x(spike, 0.2, .6, -0.01, 0);
        part_type_size_y(spike, 0.2, 5, -0.03, 0);
        part_type_direction(spike, 0, 359, 0, 0);
        part_type_orientation(spike, 0, 0, 0, 0,true);
        part_type_life(spike, 30, 40);
        part_type_color1(spike,c_red)
        
        spike2 = part_type_create();
        //part_type_sprite(spike2, s_spike, false, false, false);
        part_type_shape(spike2, pt_shape_line);
        part_type_speed(spike2, 0, 0, -0.18, 0);
        part_type_size_x(spike2, 1, 2, -0.01, 0);
        part_type_size_y(spike2, 0.1, 0.2, -0.01, 0);
        //part_type_direction(spike2, 0, 359, 0, 0);
        part_type_orientation(spike2, 0, 359, 0, 0, false);
        part_type_life(spike2, 30, 40);
        part_type_color1(spike2,c_red)
        
    }
    
function frames (_tempo)
    {
       return game_get_speed(gamespeed_fps) * _tempo
    }
    

    
    
function screenshake(_amount) {
    
    with (obj_camera) 
    {
    	    shake_intensity = max(shake_intensity, _amount);
    }
    // Se o novo tremor for maior que o atual, ele assume o comando

}
    
    
    
/// @function animation_hit_frame(frame_array)
/// @param {Array} frame_array  Um array com os frames desejados, ex: [3, 7]
function animation_hit_frame(_frames) {
    // Se não for um array, transforma em um para a função não quebrar
    if (!is_array(_frames)) _frames = [_frames];
    
    // Precisamos garantir que a variável 'last_frame' exista no objeto que chama
    if (!variable_instance_exists(id, "last_frame")) {
        last_frame = image_index;
    }

    var _hit = false;

    for (var i = 0; i < array_length(_frames); i++) {
        var _target = _frames[i];
        
        // Verifica se cruzou o frame alvo neste exato Step
        if (last_frame < _target && image_index >= _target) {
            _hit = true;
            break; // Já achou um hit, não precisa checar o resto do array agora
        }
    }

    // Reset lógico para animações que fazem loop
    if (image_index < last_frame) {
        last_frame = 0;
    } else {
        last_frame = image_index;
    }

    return _hit;
}    
    
    
    
function animation_end()
{
    var _foi = false
    if (my_image_index > image_number-1) _foi = true;
        return _foi;
}
    
    

    
    
function dano_player ()
{
    if (dar_dano == false) return;
    if (instance_place(x,y,obj_player))
    {
        if (obj_player.dano_timer <=0)
        {
            obj_player.tomar_dano()
            obj_player.spd_knock = 15;
            obj_player.dir_knock = (obj_player.dir_index * 45) - 180;
            obj_player.spd_extra = 0;
            obj_player.hit_timer = 30;
        }
    }
}    
    
    
function ajusta_depth()
{
    //depth = -y;
    depth = -bbox_bottom;
    
}


    
    
    