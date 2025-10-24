// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
enum MOVEDIR{
	UP,
	DOWN,
	URIGHT,
	ULEFT,
	DRIGHT,
	DLEFT
}



function scrHexGrid(){
	
	gridSize = global.gridSize;
	
	var _moveDir = pointer_null;
	
	if(keyboard_check_pressed(vk_numpad7)){
		_moveDir = MOVEDIR.ULEFT;
	}

	if(keyboard_check_pressed(vk_numpad8)){
		_moveDir = MOVEDIR.UP;
	}

	if(keyboard_check_pressed(vk_numpad9)){
		_moveDir = MOVEDIR.URIGHT;
	}

	if(keyboard_check_pressed(vk_numpad1)){
		_moveDir = MOVEDIR.DLEFT;
	}

	if(keyboard_check_pressed(vk_numpad2)){
		_moveDir = MOVEDIR.DOWN;
	}

	if(keyboard_check_pressed(vk_numpad3)){
		_moveDir = MOVEDIR.DRIGHT;
	}
	
	switch _moveDir{
		case MOVEDIR.UP:
			targetY-=gridSize;
		break;
		
		case MOVEDIR.DOWN:
			targetY+=gridSize;
		break;
		
		case MOVEDIR.URIGHT:
			targetY-=gridSize/2;
			targetX+=gridSize*sqrt(3)/2;
		break;
		
		case MOVEDIR.ULEFT:
			targetY-=gridSize/2;
			targetX-=gridSize*sqrt(3)/2;
		break;
		
		case MOVEDIR.DRIGHT:
			targetY+=gridSize/2;
			targetX+=gridSize*sqrt(3)/2;
		break;
		
		case MOVEDIR.DLEFT:
			targetY+=gridSize/2;
			targetX-=gridSize*sqrt(3)/2;
		break;
	}
	
	if(_moveDir != pointer_null){
		moving = true;
		speedX = (targetX-x)/(movTime * game_get_speed(gamespeed_fps));
		speedY = (targetY-y)/(movTime * game_get_speed(gamespeed_fps));
		image_index=1;
		
	}
	
	

}