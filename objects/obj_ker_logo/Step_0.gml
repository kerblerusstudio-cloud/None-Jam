y = lerp(y,113.4,10*dt)
if (sumir)
{
    image_alpha -= .6 * dt;
    if (image_alpha<= -.5)
    {
        room_goto(rm_MenuDeAudio)
    }
}