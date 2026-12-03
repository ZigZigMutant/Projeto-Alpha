// scr_config | Constantes globais do projeto


// Objeto usado como sólido em todas as colisões.

#macro COLLISION_OBJECT par_solid

// Sala onde a fase começa: para lá o jogador volta ao morrer sem ter achado um altar.

#macro LEVEL_START_ROOM Room1

// --- Enums ---

enum EnemyState { PATROL, CHASE, ATTACK, HURT, DEAD }
