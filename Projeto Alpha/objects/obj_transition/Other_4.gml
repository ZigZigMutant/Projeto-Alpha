// Só age quando a sala mudou por causa de uma transição
if (state != "changing") exit;

// Posiciona o jogador e devolve a vida que ele tinha
if (instance_exists(obj_player))
{
    with (obj_player)
    {
        x = other.target_x;
        y = other.target_y;
        hp = other.saved_hp;

        // Zera qualquer movimento que ele trouxe da sala anterior
        hspd = 0;
        vspd = 0;

        // Se nasceu dentro de um sólido (coordenada errada), sobe até ficar livre
        var _tries = 0;
        while (place_meeting(x, y, COLLISION_OBJECT) && _tries < 128)
        {
            y -= 1;
            _tries += 1;
        }
    }
}

state = "fade_in"; // Agora a tela começa a clarear