// ============================================================
// scr_collision | Colisão compartilhada entre jogador e inimigos
// ============================================================

/// @desc Quantos pixels descer para pousar numa plataforma de mão única neste frame,
///       ou -1 se não houver pouso. Só conta quem ENTRA na plataforma por cima:
///       quem sobe, ou já está dentro dela, atravessa. Anda pixel a pixel para
///       não furar plataformas finas em quedas rápidas.
///       Roda no escopo de quem chama (usa o x e o y da instância).
/// @param {Real} _vspd Velocidade vertical da instância neste frame
function platform_landing_distance(_vspd)
{
    if (_vspd <= 0) return -1;

    var _steps = ceil(_vspd);
    for (var i = 1; i <= _steps; i++)
    {
        var _enters = place_meeting(x, y + i, par_platform) && !place_meeting(x, y + i - 1, par_platform);
        if (_enters)
        {
            return i - 1;
        }
    }
    return -1;
}
