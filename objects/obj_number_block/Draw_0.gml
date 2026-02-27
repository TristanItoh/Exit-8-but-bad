draw_set_color(c_yellow);
draw_rectangle(x, y, x + 16, y + 16, false);

draw_set_font(font);
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x + 8, y + 8, number);