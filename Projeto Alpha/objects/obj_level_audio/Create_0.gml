if (!variable_global_exists("audio_fase")) {
    global.audio_fase = -1;
}

if (room != RoomBoss && !audio_is_playing(global.audio_fase)) {
    global.audio_fase = audio_play_sound(snd_level_music, 0, true);
    audio_sound_gain(global.audio_fase, 0.5, 0);
}