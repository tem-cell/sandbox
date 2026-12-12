size = 6;	// размер клетки

map_width = room_width div size;
map_height = room_height div size;

bytes_per_pixel = 3;	// количество байтов на клетку. первые 2 байта на айди, третий байт на айди цвета

map = buffer_create(map_height * map_width * bytes_per_pixel, buffer_fixed,1);	// карта
render = buffer_create(map_height * map_width * 4,buffer_fixed,1);				// рендер (для цветов)

current_selected_element = 1;
//
enum MT {powder, liquid}

function Element(_name, _movement_type,_colors) constructor {
	name = _name;
	colors = _colors;
	movement_type = _movement_type;
}

presets = [
	new Element("nil",MT.powder,[make_colour_rgb(0,0,0)]),
	new Element("sand",MT.powder,[make_colour_rgb(255, 216, 89)]) 
]

function idx(xx,yy) {return ((yy * map_width) + xx ) * bytes_per_pixel}
for (var u = 0; u < map_width; u++) {
	for (var j = 0; j < map_height; j++) {
		var off = idx(u,j);
		buffer_poke(map,off,buffer_u16,0);
		buffer_poke(map,off + 2,buffer_u8,0)
	}
}