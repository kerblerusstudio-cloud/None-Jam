if (life <=0) morte();
if (my_image_index > image_number-1) my_image_index = 0;
        // --- 3. COLISÃO HORIZONTAL ---
    if (place_meeting(x + hspd, y, obj_wall)) {
        while (!place_meeting(x + sign(hspd), y, obj_wall)) {
            x += sign(hspd);
        }
        hspd = 0;
    }
    x += hspd;

    // --- 4. COLISÃO VERTICAL ---
    if (place_meeting(x, y + vspd, obj_wall)) {
        while (!place_meeting(x, y + sign(vspd), obj_wall)) {
            y += sign(vspd);
        }
        vspd = 0;
    }
    y += vspd;
   
