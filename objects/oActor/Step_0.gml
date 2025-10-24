/// @description Insert description here
// You can write your code in this editor

if(!moving && !selected){
	//scrHexGrid();
}

if(moving){
	x+=speedX;
	y+=speedY;
	
	if(abs(y-targetY)<.1){
		x=targetX;
		y=targetY;
		instance_destroy(nextArrow)
		if(!ds_queue_empty(movePath)){	
			nextArrow = ds_queue_dequeue(movePath);
			targetX = nextArrow.x;
			targetY = nextArrow.y;
			speedX = (targetX-x)/(movTime * game_get_speed(gamespeed_fps));
			speedY = (targetY-y)/(movTime * game_get_speed(gamespeed_fps));
		}
		else{
			moving = false;
			image_index = 0;
			ds_queue_destroy(movePath);
		}
	}
}

if(selected){
	var _mousePos = scrXYToHex([mouse_x,mouse_y]);
	if(!array_equals(_mousePos,currentPathLoc) && ds_queue_size(movePath)<maxPathLength && scrCheckHexValid(_mousePos) && scrCheckHexAdj(currentPathLoc,_mousePos)){
		
		var _nextXY = scrHexToXY(_mousePos);
		var _currentXY = scrHexToXY(currentPathLoc);
		var _newArrow = instance_create_layer(_nextXY[0],_nextXY[1],"PathArrows",oPathArrow,{
			image_angle: point_direction(_currentXY[0],_currentXY[1],_nextXY[0],_nextXY[1])
		})
		
		currentPathLoc = _mousePos;
		
		ds_queue_enqueue(movePath,_newArrow);
	}
	
}
