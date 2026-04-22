
option = function(text, func=function(){}) constructor{
    
    myText = text;
    myFunction = func;
    
    draw = function(_x, _y){
        
        var w = 200;
        var h = 80;
        var frame = 0;
        
        if point_in_rectangle(mouse_x, mouse_y, _x-w*.5, _y-h*.5, _x+w*.5, _y+h*.5){
            
            if mouse_check_button(mb_left){
                
                frame = 2;
            }else{
                
                frame = 1;
            }
            if mouse_check_button_released(mb_left){
                
                myFunction();
            }
        }
        draw_set_color(c_black)
        draw_sprite_stretched(sOptionSquare, frame, _x-w*.5, _y-h*.5, w, h);
        draw_set_halign(fa_center);
        draw_set_valign(fa_center);
        draw_text(_x, _y, myText);
    }
}

options[0] = [
    
    new option("PLAY", function(){room_goto(rGame)}),
    new option("OPTIONS"),
    new option("QUIT", function(){game_end()})
]
options[1] = [
    
    new option("PLAY"),
    new option("OPTIONS"),
    new option("QUIT")
]