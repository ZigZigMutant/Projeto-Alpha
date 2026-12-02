// ============================================================
// scr_game_state | Estado global do jogo
// ============================================================
// Código fora de funções, dentro de um script, roda UMA vez ao iniciar o jogo.

// Último altar em que o jogador meditou: { room_id, x, y }. undefined = nenhum ainda.
global.checkpoint = undefined;

// true entre a morte do jogador e o nascimento dele no último altar
global.respawning = false;

// Quando true, a próxima sala de jogo começa em preto e clareia (ver start_fade_in).
// Ligue antes de room_goto: ao iniciar o jogo pelo menu e ao renascer.
global.fade_in_pending = false;

// Enquanto true, input_get() devolve tudo zerado (o fade usa isso)
global.input_locked = false;
