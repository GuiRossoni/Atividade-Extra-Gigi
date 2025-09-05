# App do Clima (Flutter) — Arquitetura Atômica

Aplicativo simples de clima refatorado para uma estrutura mais organizada usando o conceito de Design Atômico:
- Átomos (componentes bem pequenos)
- Moléculas (combinação de átomos)
- Organismo (bloco maior)
- Página (tela que usa tudo)

O objetivo foi deixar o código mais limpo, fácil de entender, manter e reutilizar.

## Estrutura do projeto

```
lib/
  main.dart                     # Ponto de entrada do app
  ui/
    atoms/
      city_title.dart           # Título da cidade
      description_text.dart     # Texto de descrição do clima
      primary_button.dart       # Botão primário (normal/outlined)
      temperature_text.dart     # Texto da temperatura
      weather_icon.dart         # Ícone/emoji do clima
    molecules/
      action_buttons.dart       # Conjunto de botões de ação
      icon_and_temp.dart        # Ícone + temperatura lado a lado
    organisms/
      weather_card.dart         # Cartão com as infos do clima
    pages/
      weather_page.dart         # Tela principal do app

Aula10_Codigo.dart              # Arquivo original (mantido como referência)
```