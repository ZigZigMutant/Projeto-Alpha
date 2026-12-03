// Tocar música do menu
audio_menu = audio_play_sound(
    snd_menu_music,
    0,
    true
);

// Definir volume
audio_sound_gain(audio_menu, 0.5, 0);