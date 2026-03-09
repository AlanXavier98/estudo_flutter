# estudo_flutter

App Flutter que lista posts da [JSONPlaceholder](https://jsonplaceholder.typicode.com/) e permite cadastrar novos (a API só simula). Lista com paginação (10 por vez), formulário com validação, tela de detalhes e cache local.

## Rodar

```bash
flutter pub get
flutter run
```

Testes: `flutter test`

## Estrutura

Organizado em camadas (domain / data / presentation), Bloc para estado, get_it para injeção e go_router para rotas. API em `core/constants`, erros em `core/errors`, datasources remoto (Dio) e local (SharedPreferences).
