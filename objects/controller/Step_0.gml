// Count down in real seconds
time_left -= delta_time / 1000000;

if (time_left <= 0) {
    loops += 1;
    time_limit += 0.5;  
    time_left = time_limit;

    with (oPlayer) {
        x = other.player_spawn_x;
        y = other.player_spawn_y;
    }
	spot_x = player_spawn_x;
    spot_y = player_spawn_y;
}


if (instance_exists(oPlayer)) {
    spot_x = lerp(spot_x, oPlayer.x, 0.05);
    spot_y = lerp(spot_y, oPlayer.y, 0.05);
}