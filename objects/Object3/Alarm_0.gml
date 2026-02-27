active = !active;
if (active) {
    mask_index = sprite_index;
    visible = true;
} else {
    mask_index = -1;
    visible = false;
}
alarm[0] = cycle_time;