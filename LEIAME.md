# Garoto da Base

Jogo de plataforma 2D feito no Godot 4.7 (renderer Compatibility).
Grupo: Enzo Maximiano Matsumoto Fernandes (RA 923107552, líder) e Matheus Cardoso Silva Ribeiro (RA 923105916) — UNINOVE.

Um garoto do morro é descoberto por um olheiro, escolhe um entre três clubes no vestiário
e precisa passar pelo campinho da favela, pela cidade e pelo estádio até virar o camisa 10 do time.

## Como abrir
Godot 4.7 → Importar → escolher o `project.godot` → F5.

## Controles
| Ação | Tecla |
|---|---|
| Andar | A / D ou setas |
| Pular | W, Espaço ou seta pra cima |
| Chute rápido | J (apertar) |
| Chute mirado | J (segurar), mirar com o mouse, soltar o J com a barra no amarelo |
| Carrinho | K |
| Pausar | Esc ou P |

## Destaques
- História com 3 cenas, escolha do time no vestiário (a luz acende no armário) e comemoração.
- A camisa do jogador e a torcida do estádio ficam na cor do time escolhido (shader `cor_do_time.gdshader`).
- Chute mirado com trajetória pontilhada e barra de força que sobe e desce (chute perfeito no amarelo).
- A bola quica nos inimigos e pode acertar outro; bola parada pode ser recolhida.
- Goleiro agarra chutes de frente e larga a bola no chão.
- Apresentação de cada personagem na primeira vez que ele aparece, e balões de fala.
- 3 fases: o Morro, a Cidade (chefe: VAR 3000) e o Estádio (chefão: Professor Durval e o CARTÃO VERMELHO).
- Portões do estádio abrem depois do chefão → tela de campeão.

## Estrutura
```
graficos/   imagens (personagens, cenários, história, interface) — todas geradas por IA
audio/      efeitos (.wav) e trilhas (.ogg), sintetizados pelo grupo
cenas/      uma cena para cada coisa
codigo/     um script para cada cena + partida.gd (autoload)
```

## Créditos
- Fonte: Pixelify Sans — The Pixelify Sans Project Authors, licença SIL Open Font License 1.1 (`graficos/fontes/LICENCA_OFL.txt`).
- Imagens: geradas por IA para o projeto.
- Sons e músicas: sintetizados pelo grupo.
