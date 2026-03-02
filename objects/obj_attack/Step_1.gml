if (!mudou) {
    if (sprite_index == spr_slash_Down || sprite_index == spr_slash_Up || sprite_index == spr_slash_Down_Right || sprite_index == spr_slash_Up_Right) {
        ss_punch(1, 3, .25);
    } else {
        ss_punch(3, 1, .25);
    }
    mudou = true;
}