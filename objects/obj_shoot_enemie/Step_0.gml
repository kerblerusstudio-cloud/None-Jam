dano_player();


    if (y >= 458)
    {
        if (desce_dnv)
        {
            y = -16;  
        desce_dnv = false; 
            speed = 4;
            //direction = 270
        return;
        } else {
        	instance_destroy();
        }

    }

if (!gravidade && !desce_dnv)
{
    if (y > room_height + 32) instance_destroy();
    if (y < -32) instance_destroy();
        if (x > room_width +32) instance_destroy();
        if (x <  -32) instance_destroy();
}