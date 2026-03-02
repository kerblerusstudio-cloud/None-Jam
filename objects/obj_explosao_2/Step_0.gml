
var _id = string(id);
if (beat_at("Explosao" + _id,1))
{


    if (timer_crescendo < tempo_crescendo)
    {
            timer_crescendo +=1;
        escx += 1;
        escy += 1;
    
    }
}
    
    if (explodir)
    {
        instance_destroy();

    }
image_xscale = lerp(image_xscale,escx, 10 *dt)
image_yscale = image_xscale;

