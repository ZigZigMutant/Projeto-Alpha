// Desenha o chão de caveiras ao longo de toda a largura da sala
var _tile_count = ceil(room_width / 32);
for (var i = 0; i < _tile_count; i++)
{
    // A variante depende só da posição, então não muda a cada frame
    var _variant = (i * 7 + (i div 3) * 5) mod sprite_get_number(spr_boss_floor);
    draw_sprite(spr_boss_floor, _variant, i * 32, floor_y);
}