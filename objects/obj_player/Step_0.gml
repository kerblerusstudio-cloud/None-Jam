// Lerp de escala roda SEMPRE, independente do lado
ajusta_depth();
_scale_x = lerp(_scale_x, 1, 12 * dt);
_scale_y = lerp(_scale_y, 1, 12 * dt);
x = clamp(x,16,784)
y = clamp(y,32,449)
if (dano_timer >0) dano_timer -= dt;
if (!imovel)
{
if (global.lado == 1)
{
    movimentacao();
    ataques();
    image_angle = 0;
    animacao();
    
    if (spd_knock >0)
    {
        spd_knock = lerp(spd_knock,0,5*dt);
        x += lengthdir_x(spd_knock,dir_knock);
        y += lengthdir_y(spd_knock,dir_knock);
    }
}

if (global.lado == 2) // borboleta
{
    movimentacao();
    atirar();
    atacando = false;
    spd_extra = 0;
    _flip = 1;
}
} 

    // aplica escala respeitando o flip
    image_xscale = _scale_x * _flip;
    image_yscale = _scale_y;

if (diminuir_alpha)
{
    hspd =0;
    vspd =0;
    ang  =0;
    image_alpha = lerp(image_alpha,0,5 * dt);
} else if (image_alpha !=1 && !diminuir_alpha2)
{
        image_alpha = lerp(image_alpha,1,5 * dt);
}

if (diminuir_alpha2)    image_alpha = lerp(image_alpha,0,.5 * dt);