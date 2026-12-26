# 🔊 ARA 4457 · Cronista · Lectura en voz alta

[![CI](https://github.com/allyxzs/ara4457/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4457/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4457/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4457/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4457/)

## Acerca de
Agente local-first y trilingüe para **Lectura en voz alta** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🔊 Calentamiento
- 🔊 Marcas de ritmo
- 🔊 Voces de personajes
- 🔊 Notas de grabación

## Captura
![ARA 4457 screenshot](docs/screenshot.png)

## Demostración
![ARA 4457 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4457.cr` with specs in `spec/ara4457_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
