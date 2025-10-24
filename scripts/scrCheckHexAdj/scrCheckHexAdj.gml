// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information




function scrCheckHexAdj(currentLoc, checkLoc){
	var _adjHexEven = [[0,-1],[0,1],[-1,0],[1,0],[-1,1],[1,1]];
    var _adjHexOdd = [[0,-1],[0,1],[-1,0],[1,0],[-1,-1],[1,-1]];
	
	var _adjacent = false;
	
	for(var i=0; i<6; i++){
		
		var _tempArr;
		if(currentLoc[0]%2){
			_tempArr = scrArrayAdd(currentLoc,_adjHexEven[i]);
		}
		else{
			_tempArr = scrArrayAdd(currentLoc,_adjHexOdd[i])
		}
		
		show_debug_message(string(checkLoc)+" vs "+ string(_tempArr));
		if(array_equals(checkLoc, _tempArr)){
			_adjacent = true;
		}
	}
	
	return _adjacent;

}