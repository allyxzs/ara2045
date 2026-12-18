# ARA 2045 · Explicador de Níveis de Autonomia

[English](README.md) · [Español](README.es.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**Suba a escada, degrau a degrau.**

Um agente ARA local-first. Roda só na sua máquina, com zero dependências e sem rede externa.

## O que faz

Explique níveis de autonomia em carros, drones e robôs: percepção, decisão, supervisão humana e plano de reserva colocam cada sistema numa escada de 0 a 5.

## Como funciona a pontuação

Cada item recebe 0–100 como média ponderada das quatro métricas (métricas invertidas contam como `100 − valor`). Faixas: ≥80 excelente, ≥65 bom, ≥50 atenção, abaixo disso crítico. Qualquer métrica com valor efetivo abaixo de 40 é sinalizada.

Percepção 30%, Tomada de decisão 30%, Supervisão humana 20%, Plano de reserva 20%.

## Demo (determinística, offline)

`./bin/ara2045 demo` — fixed fictional data, same output every run:

| Sistemas | Percepção | Tomada de decisão | Supervisão humana | Plano de reserva | Score | Band |
|---|---|---|---|---|---|---|
| City Shuttle | 88 | 82 | 64 | 79 | **79.6** | Bom |
| Warehouse Bot | 76 | 71 | 58 | 84 | **72.5** | Bom |
| Delivery Drone | 69 | 63 | 47 | 58 | **60.6** | Atenção |
| Tractor Assist | 54 | 41 | 88 | 72 | **60.5** | Atenção |
| Surgical Arm | 93 | 77 | 96 | 90 | **88.2** | Excelente |
| Toy Rover | 31 | 28 | 95 | 66 | **49.9** | Crítico |

## Print da interface

![print](assets/print.png)

## Gráfico

![grafico](assets/grafico.svg)

## Como rodar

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

## Testes

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacidade

O servidor escuta só em `127.0.0.1`. Sem conta, sem telemetria, sem CDN, sem requisições externas: suas entradas nunca saem desta máquina.

## Limites honestos

Limites honestos: a escada de 0 a 5 aqui é uma simplificação educacional, não uma classificação oficial SAE ou regulatória. As pontuações vêm das suas entradas e os sistemas da demo são fictícios.

## Licença

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
