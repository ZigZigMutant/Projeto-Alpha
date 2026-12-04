// ============================================================
// scr_audio | Efeitos sonoros do jogo
// ============================================================

// Volume geral dos efeitos (0 a 1). A música tem o volume próprio de cada objeto de áudio.
global.sfx_volume = 0.7;

/// @desc Toca um efeito sonoro com leve variação de tom (para não ficar repetitivo)
/// @param {Asset.GMSound} _sound   O som a tocar
/// @param {Real} _gain             Volume relativo deste som (padrão 1)
/// @param {Real} _pitch_variation  Variação aleatória do tom (padrão 0.08 = mais ou menos 8%)
function play_sfx(_sound, _gain = 1, _pitch_variation = 0.08)
{
    // Prioridade 5: acima da música (0 e 1), então um efeito nunca é cortado por ela
    var _instance = audio_play_sound(_sound, 5, false);

    audio_sound_gain(_instance, _gain * global.sfx_volume, 0);
    audio_sound_pitch(_instance, 1 + random_range(-_pitch_variation, _pitch_variation));

    return _instance;
}