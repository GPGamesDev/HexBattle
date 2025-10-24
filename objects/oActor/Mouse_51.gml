/// @description Insert description here
// You can write your code in this editor

if(selected){
	moving = true;
	selected = false;
	nextArrow = ds_queue_dequeue(movePath);
	targetX = nextArrow.x;
	targetY = nextArrow.y;
	speedX = (targetX-x)/(movTime * game_get_speed(gamespeed_fps));
	speedY = (targetY-y)/(movTime * game_get_speed(gamespeed_fps));

}