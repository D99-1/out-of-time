movement_speed = 1;


var horizontal_input = 0;
var vertical_input   = 0;

if (keyboard_check(ord("D"))) {
    horizontal_input = 1;
}
if (keyboard_check(ord("A"))) {
    horizontal_input = -1;
}
if (keyboard_check(ord("W"))) {
    vertical_input = -1;
}
if (keyboard_check(ord("S"))) {
    vertical_input = 1;
}


var x_speed = horizontal_input * movement_speed;
var y_speed = vertical_input   * movement_speed;

if (x_speed != 0 && y_speed != 0) {

    x_speed *= 0.707;
    y_speed *= 0.707;
}


move_and_collide(x_speed, y_speed, oSolid);


if (x_speed < 0) {
    image_xscale = 1;
} else if (x_speed > 0) {
    image_xscale = -1;
}


if (place_meeting(x, y, oStar)) {

    with (controller) {
        show_message("You escaped the maze in " + string(loops) + " loops!");
        game_restart();
    }
}