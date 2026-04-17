timer-=1/timer_decay;
if keyboard_check_pressed(vk_anykey){
    
    if keyboard_check_pressed(ord(string_upper(letter))){
        
        correct();
    }else{
        
        wrong();
    }
    chooseLetter();
}

if timer <= 0{
    
    room_goto(rGameOver)
}

var camera = view_camera[0];
//camera_set_view_pos(camera, lerp(camera_get_view_x(camera), 0, .1), lerp(camera_get_view_y(camera), 0, .1))