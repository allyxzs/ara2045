# ARA 2045 · Explicador de Niveles de Autonomía

[English](README.md) · [Português](README.pt-BR.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**Sube la escalera, peldaño a peldaño.**

Un agente ARA local-first. Se ejecuta solo en tu máquina, con cero dependencias y sin red externa.

## Qué hace

Explica niveles de autonomía en coches, drones y robots: percepción, decisión, supervisión humana y reserva colocan cada sistema en una escalera de 0 a 5.

## Cómo funciona la puntuación

Cada elemento recibe 0–100 como media ponderada de sus cuatro métricas (las invertidas cuentan como `100 − valor`). Bandas: ≥80 excelente, ≥65 bueno, ≥50 atención, por debajo crítico. Toda métrica con valor efectivo bajo 40 se marca.

Percepción 30%, Toma de decisiones 30%, Supervisión humana 20%, Reserva 20%.

## Demo (determinista, sin conexión)

`./bin/ara2045 demo` — fixed fictional data, same output every run:

| Sistemas | Percepción | Toma de decisiones | Supervisión humana | Reserva | Score | Band |
|---|---|---|---|---|---|---|
| City Shuttle | 88 | 82 | 64 | 79 | **79.6** | Bueno |
| Warehouse Bot | 76 | 71 | 58 | 84 | **72.5** | Bueno |
| Delivery Drone | 69 | 63 | 47 | 58 | **60.6** | Atención |
| Tractor Assist | 54 | 41 | 88 | 72 | **60.5** | Atención |
| Surgical Arm | 93 | 77 | 96 | 90 | **88.2** | Excelente |
| Toy Rover | 31 | 28 | 95 | 66 | **49.9** | Crítico |

## Captura de pantalla

![print](assets/print.png)

## Gráfico

![grafico](assets/grafico.svg)

## Cómo ejecutarlo

```sh
./bin/ara2045 demo
./bin/ara2045 classify exemplo/items.json
./bin/ara2045 grafico assets/grafico.svg
./bin/ara2045 serve          # http://127.0.0.1:20450
./bin/ara2045 --version
```

The web interface is trilingual (EN/PT/ES) with a visible selector; English is
the default and your choice is saved in `localStorage`.

## API

- `GET /api/health` → `{"ok":true,"agente":"ara2045","porta":20450}`
- `GET /api/demo` → scored demo items as JSON
- `POST /api/classify` with `{"items":[{"name":"…", …metrics 0–100}]}` → scored result

## Pruebas

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacidad

El servidor escucha solo en `127.0.0.1`. Sin cuenta, sin telemetría, sin CDN, sin solicitudes externas: tus entradas nunca salen de esta máquina.

## Límites honestos

Límites honestos: la escalera de 0 a 5 aquí es una simplificación educativa, no una clasificación oficial SAE o regulatoria. Las puntuaciones vienen de tus entradas y los sistemas de la demo son ficticios.

## Licencia

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
