// ============================================================
// scr_input | Único lugar do projeto que lê teclado
// ============================================================
// Se quiserem trocar as teclas ou adicionar controle (gamepad),
// só este arquivo muda. O resto do jogo usa o struct retornado.

/// @returns {Struct} Estado dos controles neste frame

 // Controles travados (ex.: durante o fade de entrada): tudo zerado,
    // sem precisar repetir a lista de teclas


function input_get()
{
    return {
        move_x:        keyboard_check(ord("D")) - keyboard_check(ord("A")),
        up:            keyboard_check(ord("W")),
        down:          keyboard_check(ord("S")),
        jump_pressed:  keyboard_check_pressed(vk_space),
		jump_held:     keyboard_check(vk_space),
        melee_pressed: keyboard_check_pressed(ord("K")),
        shoot_pressed: keyboard_check_pressed(ord("J")),
        dash_pressed:  keyboard_check_pressed(vk_shift),
        heal_pressed:  keyboard_check_pressed(ord("F")),
        interact_pressed: keyboard_check_pressed(ord("E")),
		respawn_pressed: keyboard_check_pressed(ord("R")),
		
		 // Controles dos menus
        menu_up_pressed:  keyboard_check_pressed(vk_up),
        menu_down_pressed:keyboard_check_pressed(vk_down),
        confirm_pressed:  keyboard_check_pressed(vk_enter),
        pause_pressed:    keyboard_check_pressed(vk_escape)
    };
}
