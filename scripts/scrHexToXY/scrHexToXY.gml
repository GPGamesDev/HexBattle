// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scrHexToXY(_pos){

	var _xPos = _pos[0]*global.gridWidth+global.xOffset;
	var _yPos = _pos[1]*global.gridSize+((_pos[0]%2)*(global.gridSize/2))+global.yOffset;
	
	return [_xPos,_yPos];
}