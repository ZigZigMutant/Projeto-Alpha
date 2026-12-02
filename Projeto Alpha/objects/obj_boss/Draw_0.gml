// Brilho branco rápido ao levar dano
if (flash_timer > 0)
{
    gpu_set_fog(true, c_white, 0, 1);
    draw_self();
    gpu_set_fog(false, c_white, 0, 0);
}
else
{
    draw_self();
}

// Brilho por cima do sprite:
// roxo = prestes a atacar (tiro ou mãos), verde = vulnerável
var _casting = is_telegraphing || state == BossState.HANDS;

if (_casting || state == BossState.CHANNELING)
{
    var _color = _casting ? make_color_rgb(150, 60, 230) : make_color_rgb(90, 200, 130);
    var _speed = _casting ? 40 : 120;
    var _alpha = 0.25 + 0.2 * sin(current_time / _speed);

    gpu_set_blendmode(bm_add);
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, _color, _alpha * image_alpha);
    gpu_set_blendmode(bm_normal);
}

// Aviso de onde o tiro vai sair: uma esfera que cresce na altura exata do disparo
if (is_telegraphing)
{
    var _timer = (attack_phase == 0) ? attack_timer : projectile_timer;
    var _progress = 1 - (_timer / telegraph_duration);

    var _orb_x = x + sign(image_xscale) * 32;
    var _orb_y = y - shot_patterns[shot_pattern][attack_phase];

    draw_set_color(make_color_rgb(100, 20, 160));
    draw_circle(_orb_x, _orb_y, 10 * _progress, false);

    draw_set_color(make_color_rgb(190, 100, 255));
    draw_circle(_orb_x, _orb_y, 5 * _progress, false);

    draw_set_color(c_white);
}