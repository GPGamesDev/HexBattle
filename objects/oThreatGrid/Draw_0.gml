/// @description Insert description here
// You can write your code in this editor

for(var col=0; col<global.numCols; col++){
	for(var row=0; row<global.numRows; row++){
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		var _textLoc = scrHexToXY([col,row]);
		draw_text(_textLoc[0],_textLoc[1],string(scrXYToHex(_textLoc)));		
	}
}