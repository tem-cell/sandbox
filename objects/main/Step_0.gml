function swap(x1,y1,x2,y2) {
	var s1 = idx(x1,y1);
	var s2 = idx(x2,y2);
	
	var i1 = buffer_peek(map,s1,buffer_u16);
	var i2 = buffer_peek(map,s2,buffer_u16);
	buffer_poke(map,s1,buffer_u16,i2);
	buffer_poke(map,s2,buffer_u16,i1);
	
	var ci1 = buffer_peek(map,s1 + 2,buffer_u8)
	var ci2 = buffer_peek(map,s2 + 2,buffer_u8)
	buffer_poke(map,s1,buffer_u16,ci2);
	buffer_poke(map,s2,buffer_u16,ci1);
}

for (var u = 0; u < map_width; u++) {
	for (var j = 0; j < map_height; j++) {
		var off = idx(u,j);
		var px = buffer_peek(map,off,buffer_u16);
		//if (px =)
		
		//switch ()
	}
}