# Tarefa 2 — Widgets em Flutter

Dois projetos:

- `meu_primeiro_app/` — Cartão de Perfil Interativo (tutorial, Passos 1 a 5)
- `calculadora_simples/` — Calculadora das 4 operações (exercício final)

## Como rodar

O SDK do Flutter ainda não está instalado nesta máquina. Depois de instalar:

```bash
cd meu_primeiro_app
flutter create .        # gera android/, ios/, web/ preservando lib/ e pubspec.yaml
flutter pub get
flutter run -d chrome   # ou -d windows, ou um emulador Android
```

Repita os mesmos comandos dentro de `calculadora_simples/`.

## O que cada app faz

**meu_primeiro_app** — `StatefulWidget` com `_displayedName` como estado. O usuário
digita no `TextField` (lido por um `TextEditingController`) e o `ElevatedButton`
chama `_updateName()`, que usa `setState()` para redesenhar a UI com o novo nome.

**calculadora_simples** — dois `TextField` com um controller cada, uma `Row` com
quatro `ElevatedButton` (+, -, *, /) e um `Text` mostrando `Resultado:`.
Trata entrada inválida e divisão por zero, e aceita vírgula como separador decimal.
