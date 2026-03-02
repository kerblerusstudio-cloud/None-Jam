function toggle_tela_cheia() {
    global.tela_cheia = !global.tela_cheia;
    
    if (global.tela_cheia) {
        window_set_fullscreen(true);
    } else {
        window_set_fullscreen(false);
    }
}

if (keyboard_check_pressed(vk_f4) || keyboard_check_pressed(vk_f11)) {
    toggle_tela_cheia();
}