image_speed = RATE.STOP;
//alarm[0] = game_get_speed(gamespeed_fps) * 1;
requestor_id = 0;
money = 0;
//minigame_live = false;
//minigame_over = false;
minigame = {
	live : false,
	over : false
}
alarm_live = false;
alarm_variables = {
	zero_live : false,
	one_live : false
}
seconds = 30;

//state_checkstand_one = function () {
//	move = 1;
//	move2 = move;
//	hsp = 1;
//	vsp = -1;
//	x += move * hsp;
//	y += move2 * vsp;
//}
//state_checkstand_two = function () {
//	move = 1;
//	move2 = move;
//	hsp = -1;
//	vsp = 1;
//	x += move * hsp;
//	y += move2 * vsp;
//}

//state_request_phase_one = function () {
//	show_debug_message("REQUEST PHASE ONE");
//}

state_idle = function () {
	//Do nothing
	sprite_index = sSkeleton_Down;
	if (minigame.live) {
		if (alarm_variables.zero_live == false) {
			alarm_variables.zero_live = true;
			alarm[0] = game_get_speed(gamespeed_fps) * seconds;
		}
		if (alarm_variables.one_live == false ) {
			var rng = irandom_range(1,5);
			alarm[1] = game_get_speed(gamespeed_fps) * rng;
			alarm_variables.one_live = true;
		}
	}
	if (minigame.over) {
		if (instance_number(oSkeleton_Generic) <= 0) {
			minigame.live = false;
		}
	}
}

state = state_idle;