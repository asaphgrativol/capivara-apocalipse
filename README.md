# Capivara Apocalipse

Jogo **2.5D co-op local (1 ou 2 jogadores)** em HTML5 pintado à mão: defenda sua vila contra as frutas podres usando **Espada**, **Arco**, **Machado Dourado** e **Cajado de Cristal**, colete as **4 chaves coloridas** para abrir baús, coma **Pão** para curar e tome a **Poção Azul** para o Modo Turbo!

## Jogar online
**[https://asaphgrativol.github.io/capivara-apocalipse/](https://asaphgrativol.github.io/capivara-apocalipse/)**

O `index.html` é um arquivo único 100% offline com todos os **45 sprites** embutidos e áudio procedural quente em Web Audio API (funciona no PC, tablet e celular sem internet!).

## Recursos
- **Modo 1 ou 2 Jogadores (Co-op Local)** com câmera dinâmica, *drop-in* automático e **revive de 2 segundos** encostando no parceiro caído.
- **Capivaras com rigging esquelético 2D a 60 FPS**: cabeça expressiva calma (pisca os olhos e sorri ao pegar itens), tronco e patas articulados, lenço com física de mola (verde **J1** e azul **J2**) e **combos sequenciais de 3 golpes** em cada uma das 4 armas.
- **Frutas Podres multi-pose**: Maçã Podre, Banana Podre, Uva Podre (cospe gosma) e o chefão **Rei Abacaxi Podre** a cada 5 níveis.
- **Controles automáticos**:
  - **2 controles (USB/Bluetooth)**: Controle 1 = J1 • Controle 2 = J2
  - **1 controle**: Teclado = J1 • Controle = J2
  - **Teclado**: J1 (`WASD` / `Espaço` / `Shift` / `Q`) • J2 (`Setas` / `Enter` ou `Numpad 0` / `/` ou `Numpad 1` / `M`)
  - **Celular/Tablet**: joystick virtual e botões dourados por toque + botão de tela cheia.

## Como recompilar o HTML único
``powershell
powershell -NoProfile -ExecutionPolicy Bypass -File web\build_web.ps1
``