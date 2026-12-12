var i = idx(mouse_x div size,mouse_y div size);
//show_debug_message(i);

if (buffer_peek(map,i,buffer_u16) == 0) {buffer_poke(map,i,buffer_u16,current_selected_element)}