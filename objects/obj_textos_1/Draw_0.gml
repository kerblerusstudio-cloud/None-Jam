//draw_text_transformed(room_width/2,room_height/2,obj_ritmo.beat_atual,4,4,0);
if (!obj_ritmo.beat_atual > 100) return;
draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
var y_atual = y_creditos;
for (var i = 0; i < array_length(creditos); i++) {
    var secao = creditos[i];
    
    if (secao.titulo != "") {
        for (var ox = -2; ox <= 2; ox++) {
            for (var oy = -2; oy <= 2; oy++) {
                if (ox != 0 || oy != 0) {
                    draw_set_color(c_black);
                    draw_text(400 + ox, y_atual + oy, secao.titulo);
                }
            }
        }
        draw_set_color(c_red);
        draw_text(400, y_atual, secao.titulo);
        y_atual += espacamento_titulo;
    }
    
    for (var j = 0; j < array_length(secao.nomes); j++) {
        if (secao.nomes[j] != "") {
            for (var ox = -2; ox <= 2; ox++) {
                for (var oy = -2; oy <= 2; oy++) {
                    if (ox != 0 || oy != 0) {
                        draw_set_color(c_white);
                        draw_text(400 + ox, y_atual + oy, secao.nomes[j]);
                    }
                }
            }
            draw_set_color(c_black);
            draw_text(400, y_atual, secao.nomes[j]);
            y_atual += espacamento_nome;
        }
    }
    
    y_atual += espacamento_secao;
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);