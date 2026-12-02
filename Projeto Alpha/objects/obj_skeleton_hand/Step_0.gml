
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

    // Totalmente levantada
    case HandState.ACTIVE:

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
