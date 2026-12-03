if (room == RoomBoss) {
    audio_stop_sound(global.audio_fase);
    global.audio_fase = -1;
}
else {
    if (!audio_is_playing(global.audio_fase)) {
        global.audio_fase = audio_play_sound(snd_level_music, 0, true);
        audio_sound_gain(global.audio_fase, 0.5, 0);
    }
}