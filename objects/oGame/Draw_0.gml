letterAngle = lerp(letterAngle, 0, .1);
letterScale = lerp(letterScale, 1, .1);

pointsScale = lerp(pointsScale, 1, .1);

lightAlpha = lerp(lightAlpha, 0, .05);

draw_set_color(lightColor);
draw_set_alpha(lightAlpha);
draw_rectangle(0, 0, room_width, room_height, 0);

draw_set_font(fMain);
//draw_set_valign(fa_middle);
//draw_set_halign(fa_middle);
draw_set_color(c_black)
draw_set_alpha(1);
var letW = string_width(letter);
var letH = string_height(letter);
draw_text_transformed(room_width*.5-letW*.5, room_height*.5-letH*.5, letter, letterScale, letterScale, letterAngle)

//Drawing points
draw_text_transformed(20, 20, "+" + string(global.points), pointsScale, pointsScale, 0);

//Drawing the time bar
var rectThickness = 20;
var rectHeight = 60;
var border = 40;

draw_set_color(c_black);
draw_rectangle(border, room_height-border-rectHeight, border+(room_width-border*2)*timer, room_height-border, 0);