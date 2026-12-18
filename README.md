# ARA 2045 · Autonomy Levels Explainer

[Português](README.pt-BR.md) · [Español](README.es.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**Climb the ladder, rung by rung.**

A local-first ARA agent. It runs only on your machine, with zero dependencies and no external network.

## What it does

Explain levels of autonomy across cars, drones and robots: perception, decision-making, human oversight and fallback place each system on a 0–5 ladder.

## How scoring works

Each item is scored 0–100 as a weighted mean of its four metrics (inverted metrics count as `100 − value`). Bands: ≥80 excellent, ≥65 good, ≥50 watch, below that critical. Any metric whose effective value is under 40 is flagged.

Perception 30%, Decision-making 30%, Human oversight 20%, Fallback 20%.

## Demo (deterministic, offline)

`./bin/ara2045 demo` — fixed fictional data, same output every run:

| Systems | Perception | Decision-making | Human oversight | Fallback | Score | Band |
|---|---|---|---|---|---|---|
| City Shuttle | 88 | 82 | 64 | 79 | **79.6** | Good |
| Warehouse Bot | 76 | 71 | 58 | 84 | **72.5** | Good |
| Delivery Drone | 69 | 63 | 47 | 58 | **60.6** | Watch |
| Tractor Assist | 54 | 41 | 88 | 72 | **60.5** | Watch |
| Surgical Arm | 93 | 77 | 96 | 90 | **88.2** | Excellent |
| Toy Rover | 31 | 28 | 95 | 66 | **49.9** | Critical |

## Screenshot

![print](assets/print.png)

## Chart

![grafico](assets/grafico.svg)

## Run it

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

## Tests

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacy

The server binds only to `127.0.0.1`. No account, no telemetry, no CDN, no external requests: your inputs never leave this machine.

## Honest limits

Honest limits: the 0–5 ladder here is an educational simplification, not an official SAE or regulatory classification. Scores come from your inputs and demo systems are fictional.

## License

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
