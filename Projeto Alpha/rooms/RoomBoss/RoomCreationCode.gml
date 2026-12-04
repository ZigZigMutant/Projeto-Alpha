global.camera_vertical = false;

// --- Visual da sala do boss ---

// Troca o fundo antigo e desliga a repetição horizontal
var _bg = layer_background_get_id("Backgrounds_1");
layer_background_sprite(_bg, bkg_boss_hall);
layer_background_htiled(_bg, false);

// Esconde a camada da frente antiga (colunas e correntes da catedral)
layer_set_visible("Backgrounds_2", false);

// Apaga os tiles do chão antigo (linhas 16 e 17, de y = 256 a 287)
var _tilemap = layer_tilemap_get_id("Tiles_1");
for (var _col = 0; _col < 40; _col++)
{
    for (var _row = 16; _row <= 17; _row++)
    {
        tilemap_set(_tilemap, 0, _col, _row);
    }
}

// Apaga os tiles soltos no meio da sala (o bloco e a coluna marrons que ficariam na frente do fundo novo)
for (var _col = 8; _col < 38; _col++)
{
    for (var _row = 0; _row < 16; _row++)
    {
        tilemap_set(_tilemap, 0, _col, _row);
    }
}

// O obj_chao continua sólido, só deixa de ser desenhado
with (obj_chao) visible = false;

// Cria o chão novo, atrás do player e do boss
instance_create_depth(0, 0, 200, obj_boss_floor);