if (!surface_exists(surf)) {
    surf = surface_create(room_width, room_height);
}

surface_set_target(surf);
    draw_clear_alpha(c_black, 1.0); 

    gpu_set_blendmode(bm_subtract);
    
    draw_circle_color(spot_x, spot_y, spotlight_radius, c_white, c_white, false);
    
    gpu_set_blendmode(bm_normal);
surface_reset_target();

draw_surface(surf, 0, 0);