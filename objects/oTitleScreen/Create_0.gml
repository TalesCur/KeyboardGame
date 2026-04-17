options = [
    
    option("PLAY"),
    option("OPTIONS"),
    option("QUIT")
]

option = function(text) constructor{
    
    myText = text;
    
    draw = function(_x, _y){
        
        var w = 200;
        var h = 100;
        draw_rectangle(_x-w*.5, _y-h*.5, _x+w*.5, _y+h*.5, 5);
        
    }
}