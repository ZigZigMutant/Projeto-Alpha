<div align="center">

# Projeto Alpha

**Metroidvania 2D de fantasia sombria, feito em GameMaker**

![GameMaker](https://img.shields.io/badge/GameMaker-GML-black?style=flat-square)
![Gênero](https://img.shields.io/badge/gênero-metroidvania-8b1a1a?style=flat-square)
![Plataforma](https://img.shields.io/badge/plataforma-Windows-blue?style=flat-square)
![Status](https://img.shields.io/badge/status-em%20desenvolvimento-orange?style=flat-square)


![Captura de tela do jogo] (docs/Screenshots/Print Projeto Alpha.png)

</div>

---

## Sumário

- [Sobre o projeto](#sobre-o-projeto)
- [Estado atual](#estado-atual)
- [Funcionalidades](#funcionalidades)
- [Controles](#controles)
- [Como executar](#como-executar)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Arquitetura e padrões de código](#arquitetura-e-padrões-de-código)
- [Sistemas em detalhe](#sistemas-em-detalhe)
- [Parâmetros ajustáveis](#parâmetros-ajustáveis)
- [Arte, áudio e créditos](#arte-áudio-e-créditos)
- [Limitações conhecidas](#limitações-conhecidas)
- [Roadmap](#roadmap)
- [Equipe](#equipe)
- [Licença](#licença)

---

## Sobre o projeto

**Projeto Alpha** é um jogo de plataforma e exploração no estilo *metroidvania*, com atmosfera de fantasia sombria e temática religiosa. O jogador controla um médico da peste de chapéu largo e capa azul-escura, armado com um cutelo enorme, que atravessa catacumbas e florestas mortas, enfrenta criaturas deformadas e reza em altares para recuperar as forças.

As principais inspirações são **Blasphemous** e **Castlevania**: combate corpo a corpo com golpes direcionais, pontos de descanso que funcionam como checkpoints, derrota com consequência e uma estética de pixel art sombria.

> **Nota:** "Projeto Alpha" é o nome de trabalho.

### Contexto acadêmico

Projeto desenvolvido por uma equipe de três alunos no curso de **Análise e Desenvolvimento de Sistemas (ADS)**.

| | |
|---|---|
| **Instituição** |Uninassau |
| **Disciplina** | Coding |
| **Professor(a)** | Josivan |
| **Período / ano** | 2° Período |

Os dois requisitos centrais da entrega são **um jogo totalmente funcional** e **código limpo**. Por isso, boa parte do esforço foi dedicada à arquitetura (veja [Arquitetura e padrões de código](#arquitetura-e-padrões-de-código)).

---

## Estado atual

**Já implementado**

- [x] Jogador com máquina de estados (andar, pular, dash, atacar, sofrer dano, curar, meditar, morrer)
- [x] Combate corpo a corpo com golpe para frente, para cima e para baixo (com *pogo*)
- [x] Ataque à distância que consome mana
- [x] Sistema de vida, invencibilidade temporária e empurrão ao levar dano
- [x] Poção de cura com cargas limitadas
- [x] Sistema de mana (gasta no tiro, recuperada em combate e no altar)
- [x] Altar de meditação: restaura vida, mana e poções e define o ponto de renascimento
- [x] Tela de morte ("Excommunicated") e renascimento no último altar ou no início da fase
- [x] Inimigos com máquina de estados e herança de comportamento
- [x] Plataformas de mão única (sobe por baixo, desce com um comando)
- [x] Câmera que acompanha o jogador, com limites por sala
- [x] Transição entre salas com fade e posicionamento do jogador
- [x] Fade de entrada ao iniciar o jogo
- [x] Menu inicial
- [x] HUD (vida, frascos de poção e mana)
- [x] Tilesets e fundos com parallax (catacumba e floresta morta)

**Em andamento / planejado** — veja o [Roadmap](#roadmap).

---

## Funcionalidades

### Exploração
- Salas conectadas por portas de transição com fade em preto.
- Plataformas de mão única, no estilo clássico do gênero.
- Ambientações distintas: catacumba (ossuários, arcos góticos) e floresta morta (neblina, árvores retorcidas).

### Combate
- Golpe de espada nas três direções; o golpe para baixo no ar faz o jogador quicar sobre o alvo.
- Tiro à distância com custo de mana.
- Dash com tempo de recarga.
- Inimigos que patrulham, perseguem, atacam, ficam atordoados e morrem com animação.
- Empurrão (*knockback*) e invencibilidade temporária após o dano.

### Sobrevivência e progressão
- **Poção de cura:** duas cargas; levar dano enquanto bebe cancela a cura.
- **Mana:** o tiro gasta mana; acertar golpes de espada devolve mana.
- **Altar:** meditar restaura vida, mana e poções e registra o ponto de renascimento.
- **Morte:** tela de fade em preto com o texto *Excommunicated*; o jogador volta ao último altar ou ao início da fase.

### Interface e atmosfera
- HUD com moldura de bronze para vida e mana, e frascos de poção.
- Pixel art de 64x64 (personagens) e tiles de 16x16, com paleta escura e limitada.

---

## Controles

| Ação | Tecla |
|---|---|
| Mover | `A` / `D` |
| Pular | `Espaço` |
| Dash | `Shift` |
| Golpe de espada | `K` |
| Golpe para cima | `W` + `K` |
| Golpe para baixo (no ar, com *pogo*) | `S` + `K` |
| Tiro (gasta mana) | `J` |
| Beber poção | `F` |
| Interagir / meditar no altar | `E` |
| Atravessar plataforma para baixo | `S` + `Espaço` |
| Ressurgir (na tela de morte) | `R` |
| Navegar no menu | `Setas Direcionais` / `Enter`|

---

## Como executar

### Requisitos

- **GameMaker** versão 2.3 ou superior (o projeto usa *structs*, *methods* e funções de GML 2.3+).

- Windows.

### Rodando pela IDE

```bash
git clone https://github.com/ZigZigMutant/Projeto-Alpha.git
```

1. Abra o GameMaker e escolha **Open**.
2. Selecione o arquivo `.yyp` dentro da pasta `Projeto Alpha`.
3. Pressione **F5** (*Run*).

### Gerando o executável

No GameMaker: **Build > Create Executable**.

**Download:** [Releases](https://github.com/ZigZigMutant/Projeto-Alpha/tree/main/Releases)



---

## Estrutura do repositório

```
Projeto-Alpha/
├── README.md
├── docs/
│   └── screenshots/            # Capturas de tela usadas neste README
└── Projeto Alpha/              # Projeto do GameMaker
    ├── Projeto Alpha.yyp
    ├── objects/                # Objetos (jogador, inimigos, altar, HUD, portas...)
    ├── scripts/                # Funções e configurações compartilhadas
    ├── sprites/                # Sprites e animações
    ├── tilesets/               # Tilesets das ambientações
    ├── rooms/                  # Salas
    └── ...
```

---

## Arquitetura e padrões de código

### Convenções de nomes

| Prefixo | Uso | Exemplo |
|---|---|---|
| `obj_` | Objetos que existem na sala | `obj_player`, `obj_altar` |
| `par_` | Objetos-pai (nunca colocados na sala) | `par_solid`, `par_platform` |
| `spr_` | Sprites | `spr_player`, `spr_altar` |
| `scr_` | Scripts | `scr_input`, `scr_config` |
| `Room` | Salas | `Room3` |

### Princípios aplicados

- **Máquina de estados** para o jogador e para os inimigos, com enums (`PlayerState`, `EnemyState`) em vez de textos soltos.
- **Funções pequenas**, cada uma com uma responsabilidade (`handle_movement`, `apply_collisions`, `update_dash_state`...).
- **Entrada centralizada:** nenhum objeto lê o teclado diretamente; todos usam `input_get()`.
- **Sem números mágicos:** valores de jogo viram variáveis nomeadas, agrupadas por assunto no Create do objeto.
- **Herança:** os inimigos herdam de `obj_enemy_parent`, que concentra patrulha, perseguição, dano e morte. Um inimigo novo só define valores e sprites.
- **Colisão por macro:** `COLLISION_OBJECT` aponta para o objeto-pai dos sólidos; trocar o tipo de colisão é mudar uma linha.
- **Animações guiadas pelo tempo:** beber, meditar e morrer calculam o frame pelo progresso do estado, e não por velocidade de sprite. Assim, a duração fica em um só lugar.
- **Estado global mínimo e explícito** em `scr_game_state`.

### Scripts compartilhados

| Script | Responsabilidade |
|---|---|
| `scr_input` | Leitura de todas as teclas, devolvendo uma estrutura única por frame |
| `scr_config` | Macros e enums globais |
| `scr_game_state` | Estado global: último altar, renascimento, fade de entrada, bloqueio de controles |
| `scr_collision` | Detecção de pouso em plataformas de mão única, usada pelo jogador e pelos inimigos |
| `scr_fade` | Função `start_fade_in()` |
| `scr_boss_state` | Responsável pelos Enums do chefe final |
| `scr_player_state` | Responsável pelos Enums do personagem jogavel |
| `scr_potion` | Configuração acerca da utilização das poções |
| `scr_audio` | Controle global das músicas e sfx utilizados |

### Máquina de estados do jogador

| Estado | Descrição |
|---|---|
| `FREE` | Livre: anda, pula, ataca, usa dash, bebe, interage |
| `ATTACKING` | Executando uma animação de ataque |
| `DASH` | Deslocamento rápido, sem gravidade |
| `HURT` | Sem controle por alguns frames, sofrendo empurrão |
| `HEAL` | Bebendo a poção (vulnerável) |
| `MEDITATE` | Rezando no altar (imune a dano) |
| `DEAD` | Animação de queda e tela de morte |

---

## Sistemas em detalhe

### Combate
O golpe cria uma *hitbox* (`obj_sword`) presa ao jogador, com a direção definida por `W` e `S`. Ao acertar, a espada avisa o jogador (`on_sword_hit`), que ganha mana e, se o golpe foi para baixo, quica (*pogo*). Os inimigos expõem `take_hit`, que devolve se o golpe foi aplicado.

### Poção de cura
Exige o jogador livre, no chão, com carga e com vida abaixo do máximo. A carga é gasta ao começar a beber, e a cura entra no fim da animação. Levar dano no meio cancela a cura e a carga se perde, o que dá risco ao uso em combate.

### Mana
O tiro gasta mana e, sem o bastante, não sai (a barra pisca em vermelho). Acertar golpes de espada devolve mana. Não há regeneração passiva: a mana volta em combate e no altar.

### Altar e checkpoint
Ao apertar `E` sobre o altar, o jogador faz uma reverência de 140 frames, imune a dano. No auge, o altar restaura vida, mana e poções, registra o ponto de renascimento e dispara um efeito visual.

### Morte e renascimento
Ao morrer, o jogador cai (animação), a tela escurece e aparece o texto *Excommunicated*. Depois, `R` leva ao último altar usado ou, se ainda não houver nenhum, ao início da fase, com fade de entrada.

### Plataformas de mão única
Só o topo conta como chão, e só para quem cai e entra por cima. A detecção anda pixel a pixel para não atravessar plataformas finas em quedas rápidas. `S` + `Espaço` afunda o jogador 1 pixel na plataforma, e a gravidade faz o resto. O estado de "está no chão" é calculado uma vez por frame para evitar pulos duplos acidentais ao subir por uma plataforma.

### Transição entre salas
Portas definem a sala de destino e a posição de chegada. Um controlador persistente (`obj_transition`) faz o fade em preto, troca de sala, reposiciona o jogador, devolve a vida e clareia a tela.

### Inimigos
`obj_enemy_parent` implementa os estados `PATROL`, `CHASE`, `ATTACK`, `HURT` e `DEAD`. Cada inimigo concreto (por exemplo, o Carnical) define apenas vida, dano, velocidade, alcance de visão e sprites.

### Chefe 

O Chefe herda caracteristicas do `obj_enemy_parent` porem não toda, pois é um inimigo diferente dos convencionais. É em seu `Create` e `Step` que moram sua real programação.

---

## Parâmetros ajustáveis

Valores padrão, todos no Create dos respectivos objetos.

| Parâmetro | Valor | Onde |
|---|---|---|
| Vida máxima do jogador | 100 | `obj_player` |
| Velocidade de movimento | 3 | `obj_player` |
| Impulso do pulo | -12 | `obj_player` |
| Gravidade | 0,75 | `obj_player` |
| Dash (velocidade × duração) | 8 × 10 frames, recarga de 30 | `obj_player` |
| Invencibilidade após dano | 60 frames | `obj_player` |
| Mana máxima | 50 | `obj_player` |
| Custo do tiro | 10 | `obj_player` |
| Mana ganha por golpe de espada | 6 | `obj_player` |
| Cargas de poção | 2 | `obj_player` |
| Cura por carga | 40 | `obj_player` |
| Duração da meditação | 140 frames | `obj_player` |
| Carnical: vida / dano | 30 / 20 | `obj_carnical` |


---

## Arte, áudio e créditos

### Arte
- **Personagens e inimigos:** pixel art em quadros de 64x64.
- **Tiles:** 16x16, com tilesets de catacumba e de floresta morta que compartilham o mesmo layout de índices.
- **Fundos:** camadas com parallax e neblina.
- **HUD:** molduras de bronze para vida e mana, ícones de poção.
- **Tela de morte:** textos gerados a partir das fontes **Gloock** e **Pixelify Sans**, ambas sob licença SIL Open Font License.

### Áudio

**Trilha sonora não licenciada.**\
**Creditos:** Castlevania Sound Team

**Menu:** Illusionary Dance\
**Fases:** Nocturne in the Moonlight\
**Bossfight:** Death's Ballad

**Efeitos Sonoros livres de Copyright**

### Uso de inteligência artificial
Partes do projeto foram desenvolvidas com apoio de **Claude (Anthropic), Chatgpt (OpenAI) e Gemini (Google)**, incluindo a refatoração e revisão de código GML e a geração procedural de parte dos assets (fundos, tilesets, animações e interface). Todo o material foi revisado, integrado e testado pela equipe.


### Ferramentas
- [GameMaker](https://gamemaker.io/)
- Paint
- Git e GitHub

---

## Limitações conhecidas

- **Estado entre salas:** na troca de sala, a vida é preservada, mas poções e mana voltam ao valor inicial, porque o jogador é recriado a cada sala.
- **Escala da imagem:** em janelas cuja proporção difere da resolução base, os pixels podem aparecer esticados. O ideal é usar uma janela em múltiplo inteiro da resolução do jogo.
- **Inimigos:** ainda não têm detecção de beirada e podem cair de plataformas.

---

## Roadmap

- [ ] Pulo duplo e dash como habilidades desbloqueáveis que liberam novas áreas
- [ ] Persistência completa do estado do jogador entre salas (vida, poções, mana)
- [ ] Mais tipos de inimigos (incluindo o esqueleto gigante, cujos sprites já foram criados)
- [x] Chefe com múltiplas fases de ataque
- [ ] Hitbox de ataque nos inimigos
- [ ] Objetos de perigo (espinhos) com dano
- [x] Trilha sonora e efeitos sonoros
- [x] Menu de pausa e tela de game over final
- [ ] Sistema de salvamento em arquivo

---

## Equipe

| Integrante | Responsabilidades |
|---|---|
| Lucas Manoel | Player, Colisão, Level e Hud |
| Israel Lucas | Chefe, Combate, Menus e Refatoração |
| João Paulo| Área Criativa |

---

## Licença

Projeto acadêmico. Todos os direitos reservados aos autores.

As fontes **Gloock** e **Pixelify Sans** são distribuídas sob a [SIL Open Font License 1.1](https://openfontlicense.org/).
