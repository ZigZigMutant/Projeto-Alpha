// Estados do chefe
enum BossState
{
    IDLE,
    WAITING,      // Antes da luta: parado, invulnerável, sem barra de vida
    HIDDEN,
    APPEARING,
    CHANNELING,   // Parado e vulnerável, recebe dano dobrado
    HANDS,        // Conjurando as mãos de esqueleto
    DEAD,

    // Ataque especial de invocação
    SPECIAL_ASCENDING,
    SPECIAL_CARNICAL,
    SPECIAL_SKELETONS,
    SPECIAL_DESCENDING
}

// Tipos de ataque que o chefe sorteia
enum BossAttack
{
    PROJECTILES,
    HANDS
}

// Fases de cada mão de esqueleto
enum HandState
{
    TELEGRAPH,   // Só a ponta dos dedos aparece, tremendo
    RISING,      // Sobe do chão
    ACTIVE,      // Machuca ao toque e serve de apoio para o pogo
    SINKING      // Desce de volta
}