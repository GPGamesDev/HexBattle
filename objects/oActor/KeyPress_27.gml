/// @description Insert description here
// You can write your code in this editor

if(selected){
	while(!ds_queue_empty(movePath)){
		instance_destroy(ds_queue_dequeue(movePath));
	}
	ds_queue_destroy(movePath);
	selected = false;
}