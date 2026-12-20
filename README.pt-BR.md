# Finder New File

[English](README.md)

O macOS tem "Nova Pasta" no menu do botão direito do Finder, mas não tem "Novo Arquivo". Esta extensão do Finder adiciona a opção.

Clique com o botão direito em uma área vazia da pasta, escolha **Novo Arquivo** e selecione Texto (.txt), Markdown (.md), Word (.docx), Excel (.xlsx) ou PowerPoint (.pptx). Arquivos existentes nunca são sobrescritos.

## Instalação

Requer macOS 14 ou posterior e Xcode.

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
