<img src="docs/icon.png" width="128" alt="Finder New File icon">

# Finder New File: criar arquivo novo pelo botão direito no Mac

[![Build](https://github.com/paulo-amaral/finder-new-file/actions/workflows/build.yml/badge.svg)](https://github.com/paulo-amaral/finder-new-file/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/paulo-amaral/finder-new-file)](https://github.com/paulo-amaral/finder-new-file/releases/latest) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) [![MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

[English](README.md)

O macOS tem "Nova Pasta" no menu do botão direito do Finder, mas não tem "Novo Arquivo". Esta extensão gratuita e de código aberto adiciona a opção: crie um arquivo de texto, Markdown, Word, Excel ou PowerPoint em qualquer pasta, sem abrir um aplicativo antes.

<img src="docs/menu.png" width="420" alt="Menu de contexto do Finder no macOS com o submenu New File: Text, Markdown, Word, Excel, PowerPoint">

A imagem mostra o menu em inglês. Com o macOS em português, o item é "Novo Arquivo".

Clique com o botão direito em uma área vazia da pasta, escolha **Novo Arquivo** e selecione Texto (.txt), Markdown (.md), Word (.docx), Excel (.xlsx) ou PowerPoint (.pptx). Arquivos existentes nunca são sobrescritos.

## Download

Para Macs com Apple Silicon e macOS 14 ou posterior:

1. Baixe `FinderNewFile.zip` na [versão mais recente](https://github.com/paulo-amaral/finder-new-file/releases/latest), descompacte e mova o app para `~/Applications` ou `/Applications`.
2. Abra o app. Ele não é notarizado, então o macOS bloqueia na primeira vez: vá em Ajustes do Sistema, Privacidade e Segurança, e escolha Abrir Mesmo Assim.
3. Use o botão do app para abrir os ajustes de extensões e ative o Finder New File.

## Compilar do código-fonte

Requer macOS 14 ou posterior e Xcode. Também funciona em Macs com Intel.

```bash
git clone https://github.com/paulo-amaral/finder-new-file.git
```

```bash
cd finder-new-file && ./build.sh
```

Se o menu não aparecer, abra `~/Applications/Finder New File.app` e use o botão para os ajustes de extensões.

## Limitações

- Grava apenas dentro da sua pasta pessoal e em volumes sob `/Volumes`.
- Pastas na nuvem (iCloud Drive, OneDrive, Google Drive) podem não mostrar o menu.
- O build tem assinatura ad hoc, para uso no próprio Mac.

## Desinstalação

```bash
pluginkit -e ignore -i io.github.paulo-amaral.findernewfile.extension && rm -rf "$HOME/Applications/Finder New File.app"
```

## Desenvolvimento

`./build.sh test` executa os testes. Veja [docs/design.md](docs/design.md) (em inglês).

## Licença

MIT
