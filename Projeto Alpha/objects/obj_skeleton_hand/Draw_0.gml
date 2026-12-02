var _height = floor(visible_height);

if (_height > 0)
{
    // No aviso a mão treme de leve
    var _shake = (hand_state == HandState.TELEGRAPH) ? irandom_range(-1, 1) : 0;

    // Brilho branco quando o jogador faz pogo nela
    if (flash_timer > 0) gpu_set_fog(true, c_white, 0, 1);

    // Desenha só a parte de cima do sprite (os dedos), como se saísse do chão
    draw_sprite_part(
        sprite_index, 0,
        0, 0, sprite_width, _height,
        x - sprite_xoffset + _shake, y - _height
    );

    gpu_set_fog(false, c_white, 0, 0);
}

// DEBUG: mostra a área de colisão da mão quando ela está ativa
if (hand_state == HandState.ACTIVE) draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);