
// scr_collision | Colisão compartilhada entre jogador e inimigos nas plataformas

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
