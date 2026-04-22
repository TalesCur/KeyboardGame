var menuY = 500;
var sep = 100;

for(var i = 0; i<array_length(options[0]); i++){
    
    options[0][i].draw(room_width*.5, menuY+sep*i);
}