timer += 1;

fade_alpha = clamp(timer / fade_duration, 0, 1);
title_alpha = clamp((timer - title_start) / title_fade, 0, 1);
text_alpha = clamp((timer - text_start) / text_fade, 0, 1);
prompt_alpha = clamp((timer - prompt_start) / prompt_fade, 0, 1);

// Fanfarra quando o título começa a aparecer
if (!victory_played && timer >= title_start)
{
    victory_played = true;
    play_sfx(snd_victory, 1, 0);
}

// Só dá para voltar ao menu depois que a dica aparece por completo
if (!used && prompt_alpha >= 1 && input_get().confirm_pressed)
{
    used = true;

    // Zera o progresso para que um novo jogo comece do zero
    global.checkpoint = undefined;
    global.respawning = false;

    room_goto(RoomMenu);
}