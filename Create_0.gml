image_speed = RATE.STOP;
requestor_id = 0;
money = 0;
minigame = {
	live : false,
	cooldown : false
}
alarm_live = false;
alarm_variables = {
	zero_live : false,
	one_live : false
}
seconds = 60;

state_idle = function () {
	//Do nothing
	sprite_index = sSkeleton_Down;
	if (minigame.live) {
		if (alarm_variables.zero_live == false) {
			alarm_variables.zero_live = true;
			alarm[0] = game_get_speed(gamespeed_fps) * seconds;
		}
		if (alarm_variables.one_live == false ) {
			var rng = irandom_range(1,3);
			alarm[1] = game_get_speed(gamespeed_fps) * rng;
			alarm_variables.one_live = true;
		}
	}
	if (minigame.cooldown) {
		if (instance_number(oSkeleton_Generic) <= 0) {
			minigame.cooldown = false;
		}
	}
}

state = state_idle;