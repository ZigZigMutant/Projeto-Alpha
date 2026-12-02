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


