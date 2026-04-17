intensity *= .9;
if intensity <= .1{
    
    //instance_destroy();
}
var camera = view_camera[0];
camera_set_view_pos(camera, irandom_range(-intensity, intensity), irandom_range(-intensity, intensity))