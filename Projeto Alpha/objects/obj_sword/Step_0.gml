// Sem dono, não existe golpe
if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

// Acompanha o dono
x = owner.x + offset_x;
y = owner.y + offset_y;

// Lista todos os inimigos dentro da área (maior que a máscara original)
var _hits = ds_list_create();

collision_rectangle_list(
    bbox_left - hitbox_expand,
    bbox_top - hitbox_expand,
    bbox_right + hitbox_expand,
    bbox_bottom + hitbox_expand,
    obj_enemy_parent,
    false,
    true,
    _hits,
    false
);

// O golpe vale no primeiro inimigo que aceitar o dano
var _enemy_hit = noone;

for (var _i = 0; _i < ds_list_size(_hits); _i += 1)
{
    var _enemy = _hits[| _i];

    if (_enemy.take_hit(damage, x))
    {
        _enemy_hit = _enemy;
        break;
    }
}

// A lista precisa ser destruída para não vazar memória
ds_list_destroy(_hits);

if (_enemy_hit != noone)
{
    owner.on_sword_hit(attack_dir, _enemy_hit.gives_mana);
    instance_destroy();
    exit;
}

// Quando o tempo acabar, a hitbox se destrói
lifetime -= 1;

if (lifetime <= 0)
{
    instance_destroy();
}