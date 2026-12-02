// Herda as variáveis e funções comuns dos inimigos
event_inherited();

// --- Combate ---
damage = 20;
gives_mana = false;   // Pogo nas mãos não recarrega mana (evita farmar mana)

// --- Fases e tempos (em frames) ---
hand_state = HandState.TELEGRAPH;
telegraph_duration = 60;
rise_duration = 10;
active_duration = 90;
sink_duration = 15;
timer = telegraph_duration;

// --- Visual ---
peek_height = 8;                    // Quanto da ponta dos dedos aparece no aviso
visible_height = peek_height;       // Altura visível acima do chão
max_height = sprite_height;
flash_timer = 0;


// O dano ao jogador é controlado diretamente pela mão
can_damage_player = function()
{
    return false;
}
// A mão só machuca quando está totalmente levantada
can_damage_player = function()
{
    return hand_state == HandState.ACTIVE;
}