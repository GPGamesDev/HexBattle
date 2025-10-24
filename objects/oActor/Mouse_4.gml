/// @description Insert description here
// You can write your code in this editor

selected = !selected;

if(selected){
	movePath = ds_queue_create();
	currentPathLoc = scrXYToHex([x,y]);
}

if(!selected && ds_exists(movePath,ds_type_queue)){
	ds_queue_destroy(movePath);
}
	