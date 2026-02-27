x_speed = 0;

if (!transitioning) {
    if (keyboard_check(ord("D")) || keyboard_check(vk_right)) {
        x_speed = walk_speed;
        image_xscale = abs(image_xscale);
    }
    else if (keyboard_check(ord("A")) || keyboard_check(vk_left)) {
        x_speed = -walk_speed;
        image_xscale = -abs(image_xscale);
    }
    x += x_speed;
    if (x_speed != 0) {
        if (image_speed == 0) image_index = 0;
        image_speed = 1;
    } else {
        image_speed = 0;
        image_index = 0;
    }
}

if (!transitioning) {
    if (x > room_width) {
        transitioning = true;
        target_x = 0;
        fade_state = 1;
        next_entry_side = "left";
    }
    if (x < 0) {
        transitioning = true;
        target_x = room_width;
        fade_state = 1;
        next_entry_side = "right";
    }
}

if (transitioning) {
    x_speed = 0;
    if (fade_state == 1) {
        fade_alpha += 0.05;
        if (fade_alpha >= 1) {
            fade_alpha = 1;
            fade_state = 2;
            fade_timer = 30;
            x = target_x;
            var correct;
            if (entry_side == "left") {
                correct = (next_entry_side == "left") ? !global.anomaly : global.anomaly;
            } else {
                correct = (next_entry_side == "right") ? !global.anomaly : global.anomaly;
            }
           if (correct) {
    with (obj_number_block) number++;
    if (obj_number_block.number >= 9) {
        room_goto(rm_win);
    }
} else {
    with (obj_number_block) number = 0;
}
            global.anomaly = false;
            entry_side = next_entry_side;
            with (Object2) image_speed = 1;
            with (Object5) bg_speed = -1;
            with (Object3) {
                cycle_time = room_speed * 3;
                active = true;
                mask_index = sprite_index;
                visible = true;
                alarm[0] = cycle_time;
            }
            scr_pick_anomaly();
        }
    }
    else if (fade_state == 2) {
        fade_timer--;
        if (fade_timer <= 0) fade_state = 3;
    }
    else if (fade_state == 3) {
        fade_alpha -= 0.05;
        if (fade_alpha <= 0) {
            fade_alpha = 0;
            fade_state = 0;
            transitioning = false;
        }
    }
}