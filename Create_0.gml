image_speed = RATE.STOP;
alarm[0] = game_get_speed(gamespeed_fps) * 1;
requestor_id = 0;
money = 0;
minigame_live = false;

state_checkstand_one = function () {
	move = 1;
	move2 = move;
	hsp = 1;
	vsp = -1;
	x += move * hsp;
	y += move2 * vsp;
}
state_checkstand_two = function () {
	move = 1;
	move2 = move;
	hsp = -1;
	vsp = 1;
	x += move * hsp;
	y += move2 * vsp;
}

state_request_phase_one = function () {
	show_debug_message("REQUEST PHASE ONE");
}

state_idle = function () {
	//Do nothing
	sprite_index = sSkeleton_Down;
}

state = state_idle;