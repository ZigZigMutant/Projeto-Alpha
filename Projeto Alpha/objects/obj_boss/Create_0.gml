// Herda as variáveis e funções comuns dos inimigos
event_inherited();

// Inicia a música do boss
audio_boss = audio_play_sound(snd_boss_music, 1, true);

audio_sound_gain(audio_boss, 0.5, 0);audio_sound_gain(audio_boss, 0.5, 0);
// --- Identidade ---
boss_name = "Necromante";

// --- Vida ---
hp_max = 400;
hp = hp_max;
hp_trail = hp;
hp_trail_delay = 0;

// --- Combate ---
damage = 25;

// --- Estado ---
state = BossState.WAITING;

// --- Início da luta ---
intro_delay = 90;
intro_timer = intro_delay;
fight_started = false;

// --- Ataque especial de invocação ---
special_attack_triggered = false;
special_attack_started = false;

special_target_y = 100;
special_ground_y = y;
special_fly_speed = 3;

summoned_enemy_1 = noone;
summoned_enemy_2 = noone;
summoned_enemy_3 = noone;

// --- Teletransporte ---
teleport_timer = 150;
teleport_duration = 25;
appear_duration = 20;
phase_timer = 0;

// --- Escolha do ataque (sacola embaralhada: nunca repete mais de 2 vezes seguidas) ---
current_attack = BossAttack.PROJECTILES;
attack_bag = [];

// --- Ataque de projéteis ---
attack_timer = 30;
attack_phase = 0;
projectile_delay = 35;
projectile_timer = 0;

// Padrões de tiros: altura de cada disparo acima do chão
// 20 = baixo (o jogador precisa pular), 100 = alto (o jogador não pode pular)
shot_patterns = [[20, 100], [100, 20], [20, 20]];
shot_pattern = 0;
last_shot_pattern = -1;

// --- Telégrafo (aviso antes do tiro) ---
telegraph_duration = 20;
is_telegraphing = false;

// --- Ataque das mãos de esqueleto ---
// Duração total = aviso (60) + subida (10) + ativas (90) + descida (15) + folga
hands_cast_duration = 190;
hands_timer = 0;
hands_first_x = 48;
hands_last_x = room_width - 48;
hands_spacing = 32;
hands_safe_gap = 8;   // Quantas mãos faltam no vão seguro (8 x 32 = 256 px)

// --- Canalização (janela de vulnerabilidade) ---
cycles_before_channel = 3;
attack_cycles = 0;
channel_duration = 180;
channel_timer = 0;
channel_damage_multiplier = 2;

// --- Efeitos ---
flash_timer = 0;
death_timer = 0;
death_duration = 90;

// --- Barra de vida ---
bar_width = 260;
bar_height = 8;
bar_margin_bottom = 22;


// O chefe só causa dano por contato enquanto estiver atacando
// (durante a canalização o contato é seguro, para a janela ser justa)
can_damage_player = function()
{
    return state == BossState.IDLE;
}

// O chefe só recebe dano atacando ou canalizando, e não sofre empurrão
take_hit = function(_amount, _source_x = undefined)
{
    if (state != BossState.IDLE && state != BossState.CHANNELING) return false;

    // Canalizando, o chefe está desprotegido
    if (state == BossState.CHANNELING) _amount *= channel_damage_multiplier;

    hp = max(hp - _amount, 0);
    flash_timer = 4;
    hp_trail_delay = 30;
    play_sfx(snd_boss_hurt);

    if (hp <= 0) start_death();

    return true;
}


// Faz o chefe olhar para o jogador
face_player = function()
{
    if (!instance_exists(obj_player)) return;

    var _direction = sign(obj_player.x - x);
    if (_direction != 0) image_xscale = _direction;
}


// Tira o próximo ataque da sacola; quando ela esvazia, enche e embaralha de novo
pick_next_attack = function()
{
    if (array_length(attack_bag) == 0)
    {
        attack_bag = [BossAttack.PROJECTILES, BossAttack.HANDS];

        // Embaralha (Fisher-Yates): troca cada posição com uma sorteada antes dela
        for (var _i = array_length(attack_bag) - 1; _i > 0; _i -= 1)
        {
            var _j = irandom(_i);
            var _temp = attack_bag[_i];
            attack_bag[_i] = attack_bag[_j];
            attack_bag[_j] = _temp;
        }
    }

    return array_pop(attack_bag);
}


// Sorteia um padrão de tiros diferente do último
pick_shot_pattern = function()
{
    var _new_pattern = last_shot_pattern;

    while (_new_pattern == last_shot_pattern)
    {
        _new_pattern = irandom(array_length(shot_patterns) - 1);
    }

    shot_pattern = _new_pattern;
    last_shot_pattern = _new_pattern;
}


// Dispara o projétil número _shot_index (0 ou 1) do padrão atual
fire_shot = function(_shot_index)
{
    if (!instance_exists(obj_player)) return;

    var _direction = sign(obj_player.x - x);
    if (_direction == 0) _direction = image_xscale;

    var _height = shot_patterns[shot_pattern][_shot_index];

    var _shot = instance_create_layer(x + _direction * 32, y - _height, layer, obj_necro_projectile);
    _shot.direction_x = _direction;
    play_sfx(snd_boss_shot);
}


// Cria uma fileira de mãos cobrindo o chão da arena, menos um vão seguro sorteado
spawn_hands = function()
{
    var _hand_count = floor((hands_last_x - hands_first_x) / hands_spacing) + 1;

    // Sorteia onde o vão começa (índice da primeira mão que será pulada)
    var _gap_start = irandom(_hand_count - hands_safe_gap);

    for (var _i = 0; _i < _hand_count; _i += 1)
    {
        // Mãos dentro do vão não são criadas
        if (_i >= _gap_start && _i < _gap_start + hands_safe_gap) continue;

        instance_create_layer(
            hands_first_x + _i * hands_spacing,
            special_ground_y,
            layer,
            obj_skeleton_hand
        );
    }
}

// Reinicia os tempos e sorteia o próximo ataque e o padrão de tiros
start_attack_cycle = function()
{
    teleport_timer = 150;
    attack_timer = 30;
    attack_phase = 0;
    current_attack = pick_next_attack();
    pick_shot_pattern();
}


// Começa um novo ataque (usado ao reaparecer e ao terminar a invocação)
begin_attack = function()
{
    start_attack_cycle();

    if (current_attack == BossAttack.HANDS)
    {
        state = BossState.HANDS;
        hands_timer = hands_cast_duration;
        spawn_hands();
    }
    else
    {
        state = BossState.IDLE;
    }
}


// Começa a sumir depois de um ataque (conta um ciclo para a canalização)
start_vanish = function()
{
    attack_cycles += 1;
    state = BossState.HIDDEN;
    phase_timer = teleport_duration;

    play_sfx(snd_boss_teleport);
}

// Começa a fase de invocação (usada no início da luta e aos 50% de vida)
start_summon_phase = function()
{
    state = BossState.SPECIAL_ASCENDING;
    play_sfx(snd_boss_summon);	

    // Zera as invocações anteriores, senão a segunda vez pularia a criação
    summoned_enemy_1 = noone;
    summoned_enemy_2 = noone;
    summoned_enemy_3 = noone;
}

// Decide se o chefe deve brilhar avisando o próximo tiro
update_telegraph = function()
{
    is_telegraphing = state == BossState.IDLE
        && ((attack_phase == 0 && attack_timer <= telegraph_duration)
        ||  (attack_phase == 1 && projectile_timer <= telegraph_duration));
}


// Inicia a morte do chefe
start_death = function()
{
    state = BossState.DEAD;
    is_telegraphing = false;
    death_timer = death_duration;

    play_sfx(snd_boss_death, 1, 0);

    // A música do chefe some devagar (1,5 s)
    with (obj_boss_audio) audio_sound_gain(audio_boss, 0, 1500);
}

// Atualiza a animação de morte
update_death = function()
{
    death_timer -= 1;
    image_alpha = death_timer / death_duration;

    if (death_timer <= 0)
    {
        // Fim do jogo: o chefe caiu
        instance_create_depth(0, 0, -10000, obj_end_screen);
        instance_destroy();
    }
}

// Atualiza os efeitos visuais e a barra de vida
update_effects = function()
{
    if (flash_timer > 0) flash_timer -= 1;

    if (hp_trail_delay > 0)
    {
        hp_trail_delay -= 1;
    }
    else
    {
        hp_trail = max(hp_trail - 1, hp);
    }
}


// A máscara de colisão é sempre a do sprite parado, para as poses não mudarem a hitbox
mask_index = spr_boss_idle;

// --- Poses ---
shoot_pose_timer = 0;          // Mantém a pose de tiro por alguns frames depois de atirar
shoot_pose_sprite = spr_boss_shoot_high;

// Escolhe o sprite certo para o estado atual
update_sprite = function()
{
    if (shoot_pose_timer > 0) shoot_pose_timer -= 1;

    switch (state)
    {
        case BossState.APPEARING:
            // Mostra o frame do "materializar" de acordo com o progresso do fade
            sprite_index = spr_boss_entrance;
            image_speed = 0;
            image_index = clamp(floor((1 - phase_timer / appear_duration) * image_number), 0, image_number - 1);
            break;

        case BossState.HANDS:
        case BossState.SPECIAL_ASCENDING:
        case BossState.SPECIAL_CARNICAL:
        case BossState.SPECIAL_SKELETONS:
        case BossState.SPECIAL_DESCENDING:
            sprite_index = spr_boss_summon;
            image_speed = 0.1;
            break;

        case BossState.IDLE:
            // Avisando o tiro (ou logo depois de atirar): mão na altura do disparo
            if (is_telegraphing)
            {
                var _height = shot_patterns[shot_pattern][attack_phase];
                shoot_pose_sprite = (_height >= 100) ? spr_boss_shoot_high : spr_boss_shoot_low;
                shoot_pose_timer = 12;
            }

            sprite_index = (shoot_pose_timer > 0) ? shoot_pose_sprite : spr_boss_idle;
            image_speed = 0.1;
            break;

        default:
            sprite_index = spr_boss_idle;
            image_speed = 0.1;
            break;
    }
}

// O primeiro ataque é sempre de projéteis; só sorteia o padrão
pick_shot_pattern();