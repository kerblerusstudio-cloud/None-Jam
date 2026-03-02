
var _id = string(id);
if (beat_check("Explosao" + _id,2,0))
{
    if (timer_crescendo >= tempo_crescendo && beat_check("AA" + _id,4,0))
    {
        instance_destroy();
    for (var i = 0; i < 8; i++) 
    {
        
        var _shoot = instance_create_layer(x,y,layer,obj_shoot_enemie);
        _shoot.direction = i * 45;
        _shoot.speed = 5
    	
    }
    }

    if (timer_crescendo < tempo_crescendo)
    {
            timer_crescendo +=1;
        escx += 1;
        escy += 1;
    
    }
}
    

image_xscale = lerp(image_xscale,escx, 10 *dt)
image_yscale = image_xscale;

