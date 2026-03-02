// Controle com MOUSE
if keyboard_check_pressed(vk_enter)
{
    sumir = true;
}
if (sumir)
{
    alpha -= 1 *dt
    if (alpha<=0) room_goto(rm_Menu)
}
audio_sound_gain(msc_menu_audio,global.volume_musica * global.VOLGERAL)
if (mouse_check_button(mb_left))
{
    // Verifica se clicou no slider
    if (point_in_rectangle(mouse_x, mouse_y, 
        slider_x - slider_largura/2, slider_y - slider_altura/2,
        slider_x + slider_largura/2, slider_y + slider_altura/2))
    {
        slider_sendo_arrastado = true;
    }
    
    // Verifica se clicou na barra
    if (point_in_rectangle(mouse_x, mouse_y, barra_x1, barra_y1, barra_x2, barra_y2))
    {
        slider_sendo_arrastado = true;
    }
}
else
{
    slider_sendo_arrastado = false;
}

if (sumir) exit;
 
// Arrasta o slider
if (slider_sendo_arrastado)
{
    slider_x = clamp(mouse_x, barra_x1, barra_x2);
    global.VOLGERAL = (slider_x - barra_x1) / barra_largura;
}

// Controle com TECLADO (setas)
if (keyboard_check(vk_right) || keyboard_check(vk_up))
{
    global.VOLGERAL += velocidade_teclado;
    global.VOLGERAL = clamp(global.VOLGERAL, 0, 1);
    slider_x = lerp(barra_x1, barra_x2, global.VOLGERAL);
}

if (keyboard_check(vk_left) || keyboard_check(vk_down))
{
    global.VOLGERAL -= velocidade_teclado;
    global.VOLGERAL = clamp(global.VOLGERAL, 0, 1);
    slider_x = lerp(barra_x1, barra_x2, global.VOLGERAL);
}

// Atualiza posição Y do slider
slider_y = barra_y;