# 📖 ARA 5409 · Curador · Narración de Cuentos

[![CI](https://github.com/allyxzs/ara5409/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5409/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5409/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5409/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5409/)

## Acerca de
Agente local-first y trilingüe para **Narración de Cuentos** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 📖 Primeros pasos en narración de cuentos
- 📖 Rutina de narración de cuentos
- 📖 Errores comunes en narración de cuentos
- 📖 Revisión de narración de cuentos

## Captura
![ARA 5409 screenshot](docs/screenshot.png)

## Demostración
![ARA 5409 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5409.cr` with specs in `spec/ara5409_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
