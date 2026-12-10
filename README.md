# EcoCircuito — Tecnologia que transforma vidas

Aplicativo em **Flutter** para o descarte consciente e o recondicionamento de aparelhos eletrônicos: o usuário cadastra eletrônicos usados, consulta os dispositivos e os pontos de coleta e acessa conteúdos educativos offline. O objetivo é recolher eletrônicos descartados, recondicionar os equipamentos e criar centros tecnológicos em comunidades carentes, onde os próprios moradores podem se cadastrar como coletores. Projeto da disciplina Desenvolvimento de Aplicações, 4º semestre de Engenharia de Software (UMC), 2026, alinhado ao **ODS 9 — Indústria, inovação e infraestrutura**.

## Funcionalidades

### Já implementado

- **Tela de login**: tela inicial do app, com campos de e-mail e senha e botão "Entrar" que leva à Home.
- **Home**: painel com os contadores de aparelhos cadastrados, recuperados e descartados, e o menu "O que você deseja fazer?" com a navegação para as telas do app.
- **Cadastro de dispositivo**: formulário com tipo de dispositivo, marca, modelo e estado de conservação (Funcionando, Precisa de reparo ou Sucata/Irrecuperável); ao finalizar, exibe a confirmação "Cadastro concluído!".
- **Lista de dispositivos**: aparelhos cadastrados com tipo, modelo, status (Reuso, Em reparo ou Descartado) e data, com filtros por status.
- **Conteúdo offline**: guias educativos dentro do app — "Como usar o celular para gerar renda extra", "Apps úteis offline", "Noções básicas de tecnologia" e "Segurança digital".
- **Navegação entre telas**: login, home, cadastro, dispositivos e conteúdo ligadas pela navegação do app.

### Planejado

- **Mapa de pontos de coleta**: a tela existe no projeto, mas ainda está como espaço reservado — o mapa com os pontos demarcados e a localização do usuário ainda não foram implementados.
- **Salvar os cadastros em banco de dados (Firebase)**: previsto na documentação do projeto e nas aulas de Flutter & Firebase, mas o projeto ainda não tem a dependência nem a gravação dos dados — hoje o cadastro só exibe a confirmação e a lista é fixa.
- **Autenticação de login**: a tela de login existe, mas ainda não valida e-mail e senha — o botão "Entrar" abre a Home direto.
- **Notificação em tempo real, histórico de coletas, upload de fotos do equipamento e dashboard administrativo**: mapeados na documentação como débito técnico, fora do escopo do MVP.

## Tecnologias utilizadas

- **Flutter** (Dart, SDK ^3.11.0)
- **cupertino_icons** (ícones estilo iOS)
- **Material Design** (componentes e ícones do Flutter)

## Estrutura do projeto

```text
ecocircuito/
├── lib/
│   ├── main.dart                # ponto de entrada: abre o app na tela de Login
│   └── view/
│       ├── login.dart           # tela de login
│       ├── home.dart            # painel inicial com contadores e menu
│       ├── cadastrar.dart       # formulário de cadastro de dispositivo
│       ├── dispositivos.dart    # lista de dispositivos com filtros
│       ├── conteudo.dart        # conteúdo educativo offline
│       └── mapa.dart            # tela do mapa (espaço reservado)
├── imagens/
│   └── logo.png                 # logotipo do app
├── android/                     # projeto Android
├── ios/                         # projeto iOS
├── pubspec.yaml
└── README.md
```

## Pré-requisitos

- **Flutter SDK** (Dart ^3.11.0)
- **Android Studio** com um emulador Android configurado, ou um celular Android conectado (o projeto também tem a pasta `ios/`)

## Como executar

```bash
# Clone o repositório
git clone https://github.com/beatrizjoliveira/ecocircuito.git

# Acesse a pasta do projeto
cd ecocircuito

# Baixe as dependências
flutter pub get

# Execute o app (com um emulador aberto ou celular conectado)
flutter run
```

## Autor

Desenvolvido por **Beatriz Oliveira** — [beatrizjoliveira](https://github.com/beatrizjoliveira)
