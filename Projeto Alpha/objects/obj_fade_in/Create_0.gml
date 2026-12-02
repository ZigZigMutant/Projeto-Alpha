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

