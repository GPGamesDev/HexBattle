// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scrSnapToHex(){
	show_debug_message([x,y]);
	var _newLoc = scrXYToHex([x,y]);
	show_debug_message(_newLoc);
	_newLoc = scrHexToXY(_newLoc);
	
	x = _newLoc[0];
	y = _newLoc[1];	

}