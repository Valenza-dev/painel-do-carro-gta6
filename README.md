# Painel do Carro (GTA VI)

**[Baixar a última versão](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest)** · [English](#english)

![Painel do Carro](imagens/1-capa.jpg)

Painel de instrumentos para os carros do GTA VI. Cada tipo de veículo tem o seu, que aparece sozinho quando você entra. Mod grátis de **Valenza.dev**. Esta é a primeira versão, ainda em teste.

## O que ele faz

- Quatro painéis: esportivo (também nas motos), sedã, utilitário e clássico
- Velocidade, giro, combustível e saúde do motor lidos do jogo
- Cinto de segurança: preso, você não sai do carro e a batida machuca menos
- Setas e pisca-alerta que acendem no carro, farol baixo e alto
- Tranca a distância (até 25 m), com alarme se alguém forçar a porta
- km/h ou mph, posição e tamanho ajustáveis
- Mostra a música do Tocaí, se você tiver o mod instalado (opcional)

![Os quatro painéis](imagens/3-quatro-paineis.jpg)

## Requisitos

- PC com GTA VI 1.0.2.1 rodando pelo VODKA (versão não oficial). Não funciona em PS5 nem Xbox.
- [VISE 0.9.1](https://github.com/letilav0/VISE/releases)

## Instalação

1. Feche o jogo.
2. Baixe o `.zip` em [Releases](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest) e extraia em qualquer pasta.
3. Abra **Instalar Painel do Carro.bat**. Se ele pedir, escolha a pasta do VODKA.
4. Abra o jogo e entre em um carro.

**Manual:** copie `painel_carro.luau` e a pasta `painel_carro` (estão em `arquivos`) para `VODKA\scripts`.

**Remover:** abra **Desinstalar Painel do Carro.bat**.

## Teclas

| Tecla | Função |
| --- | --- |
| `,` e `.` | Seta esquerda e direita |
| `M` | Pisca-alerta |
| `B` | Cinto |
| `T` | Farol baixo, alto, desligado |
| `Z` | Neblina (só a luz do painel) |
| `-` | Trancar e destrancar |
| `P` | Ajuste: as setas movem, `,` e `.` mudam o tamanho, `T` troca km/h e mph, `P` salva |

Para trocar as teclas, edite a tabela `KEYS` no começo do `painel_carro.luau`.

## Bom saber

- Com o cinto preso, F não abre a porta. Solte com `B` primeiro.
- A marcha é estimada pelo giro. Temperatura e ABS são simulados.
- O farol ligado pela tecla do jogo não aparece no painel. Use `T`.
- O painel some nas cutscenes e com o celular aberto, e esmaece quando chega uma notificação. Esmaecer precisa do VISE 0.9.10 ou mais novo.

## Deu problema?

Abra uma [issue](https://github.com/Valenza-dev/painel-do-carro-gta6/issues) e diga o que aconteceu, em qual carro, e cole as linhas com `[painel]` do arquivo `VODKA\vise.log`.

---

## English

**[Download the latest version](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest)**

Instrument panel for GTA VI cars. Each type of vehicle has its own dashboard, which shows up by itself when you get in. First version, still in testing. The messages shown in the game are in Portuguese.

**Features:** four dashboards (sports and motorbikes, sedan, utility, classic), speed, RPM, fuel and engine health from the game, seat belt, turn signals, hazard lights, low and high beam, remote lock with alarm, km/h or mph.

**Requirements:** PC with GTA VI 1.0.2.1 through VODKA (unofficial version) and [VISE 0.9.1](https://github.com/letilav0/VISE/releases). Not for PS5 or Xbox.

**Install:** close the game, extract the `.zip`, run **Instalar Painel do Carro.bat**, then get in a car. To do it by hand, copy `painel_carro.luau` and the `painel_carro` folder (inside `arquivos`) to `VODKA\scripts`.

**Keys:** `,` and `.` turn signals · `M` hazard lights · `B` seat belt · `T` headlights · `Z` fog (dash light only) · `-` lock · `P` adjust (arrows move, `,` and `.` resize, `T` km/h or mph, `P` saves)

**Good to know:** unbuckle with `B` before leaving the car. The gear is estimated; temperature and ABS are simulated. The dashboard hides during cutscenes and while the phone is open, and fades when a notification arrives. Fading needs VISE 0.9.10 or newer.

---

## Créditos e licença

- Painel do Carro: Valenza.dev, licença [MIT](LICENSE)
- [VISE](https://github.com/letilav0/VISE), de letilav0 (MIT)

As imagens são montagens com o painel do mod sobre cenas do jogo. Mod feito por fã, sem ligação com a Rockstar Games.
