// Inherit the parent event
event_inherited();
// Guarda posição ANTES de mover (para o burst de saída)
var _old_x = x;
var _old_y = y;



if (passaro)
{
    if (life> 112/2) image_index = 1;
    if (life> 112/3) image_index = 2;
    
     exit;
}
if (beat_check("Pos", 4, 0) && life <=37)
{
    posicao_numb += 1;
    if (posicao_numb > 9) posicao_numb = 1;
switch (posicao_numb)
{
    case 1:
        x = 64;
        y = 64;
        break;
    case 2:
        x = 64;
        y = 224;
        break;
    case 3:
        x = 64;
        y = 384;
        break;
    case 4:
        x = 384;
        y = 74;
        break;
    case 5:
        x = 384;
        y = 384;
        break;
    case 6:
        x = 704;
        y = 64;
        break;
    case 7:
        x = 704;
        y = 224;
        break;
    case 8:
        x = 704;
        y = 384;
        break;
    case 9:
        x = 384;
        y = 224;
        break;

    default:
        x = 384;
        y = 224;
        break;
}


    if (gato)
    {

        hit_timer = 20;
        ss_punch(1.3, 0.6, 10);

        create_particle(
            x - 10, x + 10,
            y - 10, y + 10,
            ps_shape_ellipse, ps_distr_gaussian,
            ball, 50
            

        );
        obj_camera.screen_shake(5,30);
    }
    // ─────────────────────────────────────────────────────────────────────
}
