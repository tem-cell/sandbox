for (var u = 0; u < map_width; u++) {
	for (var j = 0; j < map_height; j++) {
		var off = idx(u,j);
		var px = buffer_peek(map,off,buffer_u16);
		if (px == 0) continue;
		
		draw_set_colour(presets[px].colors[0]);
		draw_point(u * size,j * size);
	}
}