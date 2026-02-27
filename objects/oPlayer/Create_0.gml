x_speed = 0; 

y_speed = 0; 

walk_speed = 1; 

start_x = 16;
start_y = 112;

transitioning = false;
fade_alpha = 0;
fade_timer = 0;
fade_state = 0; // 0 = idle, 1 = fade in, 2 = wait, 3 = fade out

global.anomaly = false;
entry_side = "left"; // player starts on left, so they entered from the left

camera_set_view_target(view_camera[0], id);
camera_set_view_size(view_camera[0], 320, 180); // adjust to your resolution