/// @description Insert description here
// You can write your code in this editor

hexCoord = scrXYToHex([mouse_x,mouse_y]);

hexPos = scrHexToXY(hexCoord);

x = hexPos[0];
y = hexPos[1];

image_index = scrCheckHexAdj(scrXYToHex([oActor.x,oActor.y]),hexCoord);