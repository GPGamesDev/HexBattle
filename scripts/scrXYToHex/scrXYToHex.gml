// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scrXYToHex(_loc){
	
	//Get approx column
	var _colEst = (_loc[0]-global.xOffset)/global.gridWidth; 
	
	//Get approx row
	var _rowEst = (_loc[1]-global.yOffset)/(global.gridSize);
	
	var _colOps = [floor(_colEst),ceil(_colEst)];
	var _rowOps = [floor(_rowEst),ceil(_rowEst)];
	
	var _dist = global.gridWidth*4;
	var _minDist = _dist;
	
	for(var i = 0; i<=1; i++){
		for(var j = 0; j<=1; j++){
			var _otherLoc = scrHexToXY([_colOps[i],_rowOps[j]]);
			_dist = point_distance(_loc[0],_loc[1],_otherLoc[0],_otherLoc[1]);
			//draw_line_width(_loc[0],_loc[1],_otherLoc[0],_otherLoc[1],5);
			if(_dist<_minDist){
				_colEst = _colOps[i];
				_rowEst = _rowOps[j];
				_minDist = _dist;
			}
		}
	}
	
	return [_colEst, _rowEst]

}