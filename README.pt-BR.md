# 🏘️ ARA 5766 · Organizador · Memória de Bairros

[![CI](https://github.com/allyxzs/ara5766/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5766/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5766/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5766/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5766/)

## Sobre
Agent local-first e trilíngue para **Memória de Bairros** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🏘️ Mapa de memória de bairros
- 🏘️ Diário de memória de bairros
- 🏘️ Perguntas sobre memória de bairros
- 🏘️ Próximos passos em memória de bairros

## Print
![ARA 5766 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5766 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: guarde os originais e respeite privacidade e direitos sobre acervos de família.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5766.cr` with specs in `spec/ara5766_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
