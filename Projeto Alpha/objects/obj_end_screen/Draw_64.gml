var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _cx = floor(_w / 2);
var _cy = floor(_h / 2);

// Véu preto escurecendo a tela
draw_set_color(c_black);
draw_set_alpha(fade_alpha);
draw_rectangle(0, 0, _w, _h, false);

// Textos centralizados, na fonte do menu
draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Título dourado, com uma sombra escura atrás para dar leitura
draw_set_alpha(title_alpha);
draw_set_color(make_color_rgb(24, 12, 4));
draw_text(_cx + 1, _cy - 34 + 1, "O NECROMANTE CAIU");
draw_set_color(make_color_rgb(200, 172, 112));
draw_text(_cx, _cy - 34, "O NECROMANTE CAIU");

// Agradecimento
draw_set_alpha(text_alpha);
draw_set_color(c_white);
draw_text(_cx, _cy + 6, "Obrigado por jogar!");

// Dica para voltar ao menu
draw_set_alpha(prompt_alpha);
draw_set_color(make_color_rgb(172, 22, 34));
draw_text(_cx, _cy + 46, "ENTER - Voltar ao menu");

// Restaura as configurações de desenho
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);