
switch (hand_state)
{
    // Aviso: só a ponta dos dedos aparece
    case HandState.TELEGRAPH:

        timer -= 1;

        if (timer <= 0)
        {
            hand_state = HandState.RISING;
            timer = rise_duration;
        }

        break;

    // Sobe do chão
    case HandState.RISING:

        timer -= 1;
        visible_height = lerp(peek_height, max_height, 1 - (timer / rise_duration));

        if (timer <= 0)
        {
            visible_height = max_height;
            hand_state = HandState.ACTIVE;
            timer = active_duration;
        }

        break;

    // Totalmente levantada: machuca o jogador que estiver na área dela
    case HandState.ACTIVE:

                // Área que machuca: ignora os 10 px do topo, então encostar de leve ou
        // pousar com a ponta dos pés bem em cima da mão ainda não dá dano
        var _player = collision_rectangle(
            x - sprite_width / 2, y - visible_height + 10,
            x + sprite_width / 2, y,
            obj_player, false, true
        );

        // Logo depois de um pogo o jogador está protegido, senão o próprio quique machucaria
        if (_player != noone && _player.pogo_contact_timer <= 0)
        {
            _player.take_damage(damage, x);
        }

        timer -= 1;

        if (timer <= 0)
        {
            hand_state = HandState.SINKING;
            timer = sink_duration;
        }

        break;

    // Volta para o chão e some
    case HandState.SINKING:

        timer -= 1;
        visible_height = max_height * (timer / sink_duration);

        if (timer <= 0)
        {
            instance_destroy();
        }

        break;
}

// Atualiza o efeito visual de dano
if (flash_timer > 0)
{
    flash_timer -= 1;
}
