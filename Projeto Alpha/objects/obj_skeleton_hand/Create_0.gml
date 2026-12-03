// Herda as variáveis e funções comuns dos inimigos
event_inherited();

// --- Combate ---
damage = 20;
gives_mana = false;   // Pogo nas mãos não recarrega mana (evita farmar mana)

// --- Fases e tempos (em frames) ---
hand_state = HandState.TELEGRAPH;
telegraph_duration = 60;
rise_duration = 10;
active_duration = 60;
sink_duration = 15;
timer = telegraph_duration;

// --- Visual ---
peek_height = 8;                    // Quanto da ponta dos dedos aparece no aviso
visible_height = peek_height;       // Altura visível acima do chão
max_height = sprite_height;
flash_timer = 0;


// O dano ao jogador é aplicado direto no Step da mão (ver HandState.ACTIVE),
// então o contato do jogador não precisa (e não deve) causar dano também
can_damage_player = function()
{
    return false;
}

// A mão não leva dano nem "morre": serve só de apoio para o pogo (e só quando ativa)
take_hit = function(_amount, _source_x = undefined)
{
    if (hand_state != HandState.ACTIVE) return false;

    flash_timer = 4;
    return true;
}