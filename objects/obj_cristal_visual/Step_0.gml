if (para) 
{
    obj_camera.shake_inicial = lerp(obj_camera.shake_mag_inicial,0,6 *dt)
    exit;
}
aumenta_mag -= dt
if (aumenta_mag <=0)
{
    mag += .25;
    obj_camera.screen_shake(mag, 120);

}

