backgroundColor = c_white;

global.lastScore = global.points;
global.points = 0;
pointsScale = 1;

letter = "";
letterAngle = 0;
letterScale = 1;

timer = 1;
timer_decay = 200;

lightColor = c_white;
lightAlpha = 0;

LETTERLIST = "abcdefghijklmnopqrstuvwxyz";
NUMBERLIST = "1234567890"
ESPECIALCHARACTERLIST= ""

chooseLetter = function(){
    
    var canList = LETTERLIST;
    
    letter = choose_array(canList);
    letterAngle = 20;
    letterScale = 3;
}



correct = function(){
    
    add_points(10)
    lightColor = c_lime;
    lightAlpha = 1;
    show_debug_message("acerto miseravi");
    timer_decay=max(timer_decay-5.5, 1);
    timer = 1;
}

wrong = function(){
    
    shake_screen(20)
    lightColor = c_red;
    lightAlpha = 1;
    show_debug_message("ERRRROOOOOUUUU!");
    timer*=.7
}

add_points = function(_points){
    
    global.points+=10;
    instance_create_layer(20, 50, layer, oPoint, {points : "+" + string(_points)});
    pointsScale = 1.5;
}

chooseLetter()