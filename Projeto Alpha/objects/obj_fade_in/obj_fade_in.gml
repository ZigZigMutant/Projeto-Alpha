// ============================================================
// obj_fade_in | CREATE
// ============================================================
// Sem sprite. Criado por start_fade_in() (depth -20000).
fade_duration = 60;   // Frames para ir do preto total à tela normal
hold_duration = 15;   // Frames de preto total antes de começar a clarear
lock_input = true;    // Jogador sem controle enquanto a tela está escura

timer = 0;
fade_alpha = 1;
global.input_locked = lock_input;


// ============================================================
// obj_fade_in | STEP
// ============================================================
timer += 1;

// Clareia com suavização (começa e termina devagar)
var _t = clamp((timer - hold_duration) / fade_duration, 0, 1);
fade_alpha = 1 - _t * _t * (3 - 2 * _t);

if (_t >= 1)
{
    instance_destroy();
}


// ============================================================
// obj_fade_in | DRAW GUI
// ============================================================
draw_set_color(c_black);
draw_set_alpha(fade_alpha);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_set_color(c_white);


// ============================================================
// obj_fade_in | CLEAN UP
// ============================================================
// Roda ao destruir o objeto e também se a sala mudar no meio do fade:
// garante que os controles nunca fiquem travados
global.input_locked = false;
