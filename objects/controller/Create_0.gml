time_limit = 1;
time_left  = time_limit;
loops      = 0;

player_spawn_x = oPlayer.x;
player_spawn_y = oPlayer.y;

surf = -1; 
spotlight_radius = 25; 

spot_x = 0;
spot_y = 0;


if (instance_exists(oPlayer)) {
    spot_x = oPlayer.x;
    spot_y = oPlayer.y;
}
