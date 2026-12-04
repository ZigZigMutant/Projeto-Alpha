// Criado pelo chefe ao morrer (depth -10000, acima de tudo).

// Tempos, em frames
fade_duration = 120;     // Tela escurecendo até o preto total
title_delay = 30;        // Pausa no preto antes do título
title_fade = 80;         // Fade-in do título
text_delay = 60;         // Pausa depois do título
text_fade = 60;          // Fade-in do agradecimento
prompt_delay = 90;       // Pausa antes da dica
prompt_fade = 40;        // Fade-in da dica

// Em que frame cada etapa começa
title_start = fade_duration + title_delay;
text_start = title_start + title_fade + text_delay;
prompt_start = text_start + text_fade + prompt_delay;

timer = 0;
fade_alpha = 0;
title_alpha = 0;
text_alpha = 0;
prompt_alpha = 0;
victory_played = false;
used = false;            // Impede apertar ENTER duas vezes