var menuY = 800;
var sep = 120;

for(var i = 0; i<array_length(options); i++){
    
    options[i].draw(room_width*.5, menuY*sep*i);
}