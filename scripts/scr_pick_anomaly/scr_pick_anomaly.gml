var roll = irandom(19);
switch (roll) {
    case 0: case 1: case 2: case 3: case 4: case 5:
        global.anomaly = false;
    break;
    case 6:
        global.anomaly = true;
        var target = irandom_range(1, 6);
        with (Object2) { if (fan_id == target) image_speed = 0; }
    break;
    case 7:
        global.anomaly = true;
        var target = irandom_range(1, 6);
        with (Object2) { if (fan_id == target) image_speed = 2; }
    break;
    case 8:
        global.anomaly = true;
        var target = irandom_range(1, 6);
        with (Object2) { if (fan_id == target) image_speed = 0.5; }
    break;
    case 9:
        global.anomaly = true;
        with (Object2) image_speed = 4;
    break;
    case 10:
        global.anomaly = true;
        with (Object2) image_speed = 0.25;
    break;
    case 11:
        global.anomaly = true;
        with (Object5) bg_speed = -0.33;
    break;
    case 12:
        global.anomaly = true;
        with (Object5) bg_speed = -3;
    break;
    case 13:
        global.anomaly = true;
        with (Object5) bg_speed = 1;
    break;
    case 14:
        global.anomaly = true;
        with (Object3) cycle_time = room_speed * 6;
    break;
    case 15:
        global.anomaly = true;
        with (Object3) cycle_time = room_speed * 0.75;
    break;
    case 16:
        global.anomaly = true;
        with (Object3) {
            active = true;
            mask_index = sprite_index;
            visible = true;
            alarm[0] = -1;
        }
    break;
    case 17: case 18: case 19:
        global.anomaly = false;
    break;
}