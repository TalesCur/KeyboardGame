scaleAdd+=.25;

if !shaked textScale-=scaleAdd;
if textScale <= 1{
    
    if !shaked{
        
        shaked = true
        shake_screen(5);
        textScale = 1;
    }
}

if keyboard_check_pressed(ord("R")){
    room_goto(rGame)
}