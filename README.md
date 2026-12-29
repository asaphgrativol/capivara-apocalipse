# Capivara Apocalipse

Jogo **2.5D co-op local (1, 2 ou 3 jogadores)** em HTML5 pintado à mão: defenda sua vila contra as frutas podres usando **Espada**, **Arco**, **Machado Dourado**, **Cajado de Cristal** e as segundas armas (**Carta**, **Bomba** e **Cajado de Raio**), colete as **4 chaves coloridas** para abrir baús, coma **Pão** para curar e tome a **Poção Azul** para o Modo Turbo!

## Jogar online
**[https://asaphgrativol.github.io/capivara-apocalipse/](https://asaphgrativol.github.io/capivara-apocalipse/)**

O `index.html` é um arquivo único 100% offline com todos os **45 sprites** embutidos e áudio procedural quente em Web Audio API (funciona no PC, tablet e celular sem internet!).

## Recursos
- **Modo 1, 2 ou 3 Jogadores (Co-op Local)** com câmera dinâmica, *drop-in* automático e **revive de 2 segundos** encostando no parceiro caído.
- **Capivaras com rigging esquelético 2D a 60 FPS**: cabeça expressiva calma (pisca os olhos e sorri ao pegar itens), tronco e patas articulados, lenço com física de mola (verde **J1**, azul **J2** e rosa **J3**) e **combos sequenciais de 3 golpes** em cada uma das 4 armas.
- **Frutas Podres multi-pose**: Maçã Podre, Banana Podre, Uva Podre (cospe gosma) e o chefão **Rei Abacaxi Podre** a cada 5 níveis.
- **Controles automáticos**:
  - **3 controles (USB/Bluetooth)**: Controle 1 = J1 • Controle 2 = J2 • Controle 3 = J3
  - **2 controles**: Em 3P: Teclado = J1 • Controle 1 = J2 • Controle 2 = J3
  - **1 controle**: Em 3P: Teclado = J1/J2 • Controle = J3 (em 2P: Teclado = J1 • Controle = J2)
  - **Teclado**: J1 (`WASD` / `Espaço` / `Shift` / `Q`) • J2 (`Setas` / `Enter` ou `Numpad 0` / `/` ou `Numpad 1` / `M`) • J3 (`IJKL` / `U` / `O` / `Y`)
  - **Celular/Tablet**: joystick virtual e botões dourados por toque + botão de tela cheia.

## Como recompilar o HTML único
``powershell
powershell -NoProfile -ExecutionPolicy Bypass -File web\build_web.ps1
``