// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scrCheckHexValid(_hexLoc){
	
	return _hexLoc[0]<global.numCols && _hexLoc[1]<global.numRows && _hexLoc[0]>=0 && _hexLoc[1]>=0;

}