# projectflutter

# EA FC 26 — Squad Builder & 16 Draft Packs (Flutter)

Aplicativo interativo de montagem de times de futebol em **Flutter** para **VS Code**, inspirado na estética visual do **EA FC 26**. Permite escalar jogadores reais de **8 clubes globais** da **Premier League** e **La Liga**, abrir **16 pacotinhos individuais de Draft** com animação de revelação, gerenciar titulares e reservas, calcular o entrosamento por clube e avaliar o nível final do elenco.

---

## Funcionalidades Principais

* **8 Clubes Globais (Premier League & La Liga):**
  * **La Liga:** Real Madrid, FC Barcelona, Atlético de Madrid e Real Betis.
  * **Premier League:** Manchester City, Liverpool, Arsenal e Chelsea.
* **Atletas Reais com Overall (70–100) e Funções:**
  * **Goleiro (`GOL`)**
  * **Lateral Esquerdo (`LE`)**
  * **Defensor (`DEF`)**
  * **Lateral Direito (`LD`)**
  * **Meio-Campo (`MEI`)**
  * **Atacante (`ATA`)**
* **16 Pacotinhos Individuais no Modo Draft:**
  * Cada pacote reúne **4 atletas** sem repetição de jogadores já escolhidos e prioriza opções para as posições ainda em aberto no campo.
  * Animação de abertura do pacote e revelação progressiva das cartas antes da escolha.
  * Preenchimento dinâmico por função nos **11 titulares** e envio automático para os **5 reservas** quando o jogador já estiver escolhido, quando as vagas da função/titulares estiverem completas ou quando exceder o limite inicial.
* **Modo Livre + Arrastar e Soltar (*Drag & Drop*):**
  * Filtros por busca, clube e função para escalar manualmente no campo com validação da função exigida em cada posição.
* **Entrosamento de Clube (+0.5 na Média):**
  * Jogadores escalados em campo que compartilham o mesmo clube adicionam **+0.5** cada ao cálculo da média geral do time (limitado a `100.0`).
* **Finalização e Classificação do Elenco:**
  * Ao clicar em **FINALIZAR TIME**, exibe a média final e a classificação correspondente:
    * **70 a 80:** *"Seu time é classificado para a europa league."*
    * **80 a 90:** *"A CHAMPIONS TE ESPERA rs!"*
    * **90 a 100:** *"O seu time É GALÁCTICO!!!"*
  * Botão **MONTAR OUTRO TIME** para resetar o jogo e iniciar uma nova montagem.

---

## creditos

Paulo Ricardo Silveira

## Como Executar no VS Code

1. Certifique-se de ter o **Flutter SDK** e a extensão **Flutter** instalados no VS Code.
2. Crie um novo projeto Flutter:
   * Pressione `Ctrl + Shift + P` (ou `Cmd + Shift + P` no macOS) -> **`Flutter: New Project`** -> **`Application`**.
3. Substitua o conteúdo de `lib/main.dart` pelo código do projeto.
4. Execute o aplicativo pressionando **`F5`** ou rodando no terminal integrado:

```bash
flutter run -d chrome



