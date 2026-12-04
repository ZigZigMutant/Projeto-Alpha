// O ataque especial é liberado ao chegar em 50% da vida (vale em qualquer estado vivo)
if (state != BossState.DEAD && hp <= hp_max * 0.5)
{
    special_attack_triggered = true;
}

// Comportamento do chefe de acordo com seu estado
switch (state)
{
    // ==========================================
    // ESTADO: WAITING (antes da luta começar)
    // ==========================================
    case BossState.WAITING:

        face_player();

        intro_timer -= 1;

        // Quando o tempo acaba a luta começa com a primeira invocação
        if (intro_timer <= 0)
        {
            fight_started = true;
            start_summon_phase();
        }

        break;


    // ==========================================
    // ESTADO: IDLE (ataca com projéteis)
    // ==========================================
    case BossState.IDLE:

        face_player();

        // Controla o tempo até desaparecer
        teleport_timer -= 1;

        // Fase 0: espera e dispara o primeiro projétil
        if (attack_phase == 0)
        {
            attack_timer -= 1;

            if (attack_timer <= 0)
            {
                fire_shot(0);
                attack_phase = 1;
                projectile_timer = projectile_delay;
            }
        }
        // Fase 1: espera e dispara o segundo projétil
        else if (attack_phase == 1)
        {
            projectile_timer -= 1;

            if (projectile_timer <= 0)
            {
                fire_shot(1);
                attack_phase = 2;
            }
        }

        // Desaparece quando o tempo acaba
        if (teleport_timer <= 0)
        {
            start_vanish();
        }

        break;


    // ==========================================
    // ESTADO: HIDDEN (some, teletransporta e decide o que vem depois)
    // ==========================================
    case BossState.HIDDEN:

        phase_timer -= 1;

        // Desaparece gradualmente
        image_alpha = phase_timer / teleport_duration;

        if (phase_timer <= 0)
        {
            // Teletransporta para o lado oposto da arena
            if (x < room_width / 2)
                x = room_width - 128;
            else
                x = 128;

            if (special_attack_triggered && !special_attack_started)
            {
                // Prioridade 1: ataque especial de invocação
                special_attack_started = true;
                start_summon_phase();
                image_alpha = 1;
            }
            else if (attack_cycles >= cycles_before_channel)
            {
                // Prioridade 2: janela de vulnerabilidade
                attack_cycles = 0;
                state = BossState.CHANNELING;
                channel_timer = channel_duration;
                image_alpha = 1;
            }
            else
            {
                // Caso normal: reaparece para atacar
                state = BossState.APPEARING;
                phase_timer = appear_duration;
                image_alpha = 0;
                play_sfx(snd_boss_teleport, 0.7);
            }
        }

        break;


    // ==========================================
    // ESTADO: APPEARING (reaparece gradualmente)
    // ==========================================
    case BossState.APPEARING:

        face_player();

        phase_timer -= 1;
        image_alpha = 1 - (phase_timer / appear_duration);

        if (phase_timer <= 0)
        {
            image_alpha = 1;
            begin_attack();
        }

        break;


    // ==========================================
    // ESTADO: CHANNELING (parado e vulnerável)
    // ==========================================
    case BossState.CHANNELING:

        face_player();

        channel_timer -= 1;

        // Quando acaba, some e teletransporta de novo
        if (channel_timer <= 0)
        {
            state = BossState.HIDDEN;
            phase_timer = teleport_duration;
        }

        break;


    // ==========================================
    // ESTADO: HANDS (conjura as mãos e espera elas passarem)
    // ==========================================
    case BossState.HANDS:

        face_player();

        hands_timer -= 1;
		
        // Som das mãos subindo (quando acaba o aviso de 60 frames das mãos)
        if (hands_timer == hands_cast_duration - 60) play_sfx(snd_hand_rise);

        // As mãos cuidam de si mesmas; o chefe só espera e depois some
        if (hands_timer <= 0)
        {
            start_vanish();
        }

        break;


    // ==========================================
    // ESTADO: DEAD
    // ==========================================
    case BossState.DEAD:

        update_death();

        break;


    // ==========================================
    // ESTADO: SPECIAL_ASCENDING
    // ==========================================
    case BossState.SPECIAL_ASCENDING:

        // O chefe sobe até a altura definida
        if (y > special_target_y)
        {
            y -= special_fly_speed;
        }
        else
        {
            y = special_target_y;

            // Próxima etapa: invocar o carniçal
            state = BossState.SPECIAL_CARNICAL;
        }

        break;


    // ==========================================
    // ESTADO: SPECIAL_CARNICAL
    // ==========================================
    case BossState.SPECIAL_CARNICAL:

        // Invoca o carniçal apenas uma vez
        if (summoned_enemy_1 == noone)
        {
            var _spawn_x = room_width / 2;

            if (instance_exists(obj_player))
            {
                _spawn_x = clamp(
                    obj_player.x + (obj_player.x < room_width / 2 ? 120 : -120),
                    64,
                    room_width - 64
                );
            }

            summoned_enemy_1 = instance_create_layer(_spawn_x, 200, layer, obj_carnical);
        }
        // Aguarda o carniçal ser derrotado
        else if (!instance_exists(summoned_enemy_1))
        {
            // Próxima onda: dois esqueletos
            state = BossState.SPECIAL_SKELETONS;
        }

        break;


    // ==========================================
    // ESTADO: SPECIAL_SKELETONS
    // ==========================================
    case BossState.SPECIAL_SKELETONS:

        // Invoca os dois esqueletos apenas uma vez
        if (summoned_enemy_2 == noone && summoned_enemy_3 == noone)
        {
            summoned_enemy_2 = instance_create_layer(room_width * 0.35, 200, layer, obj_esqueleto);
            summoned_enemy_3 = instance_create_layer(room_width * 0.65, 200, layer, obj_esqueleto);
        }
        // Aguarda os dois serem derrotados
        else if (!instance_exists(summoned_enemy_2) && !instance_exists(summoned_enemy_3))
        {
            state = BossState.SPECIAL_DESCENDING;
        }

        break;


    // ==========================================
    // ESTADO: SPECIAL_DESCENDING
    // ==========================================
    case BossState.SPECIAL_DESCENDING:

        // Desce em direção à posição original
        y = min(y + special_fly_speed, special_ground_y);

        // Quando chegar ao chão, retoma o combate
        if (y >= special_ground_y)
        {
            y = special_ground_y;
            begin_attack();
        }

        break;
}


// Atualiza o aviso de ataque, a pose e os efeitos visuais
update_telegraph();
update_sprite();
update_effects();