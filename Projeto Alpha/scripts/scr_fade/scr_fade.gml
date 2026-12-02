// ============================================================
// scr_fade | Fade de entrada (do preto para o jogo)
// ============================================================

/// @desc Faz a tela clarear a partir do preto. Seguro de chamar mais de uma vez:
///       se já existe um fade em andamento, não cria outro.
function start_fade_in()
{
    if (!instance_exists(obj_fade_in))
    {
        instance_create_depth(0, 0, -20000, obj_fade_in); // Acima do HUD e de tudo
    }
}
