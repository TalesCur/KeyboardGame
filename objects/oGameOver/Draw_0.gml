draw_set_halign(fa_center);
draw_set_valign(fa_center);
draw_text_transformed(x, y, "Game Over", textScale, textScale, 0);

//Drawing points
if shaked {
    
    draw_text_transformed(room_width*.5, room_height-200, $"You made +{global.points} points!", .7, .7, 0);
    if global.points > global.lastScore{
        
        draw_text_transformed(room_width*.5, 300, "NEW RECORD!", .8-sin(current_time/500)*.2, .8+sin(current_time/500)*.2, 0);
    }
}