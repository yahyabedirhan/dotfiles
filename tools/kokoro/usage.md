# Kokoro usage

## Voices

- Pass `repo_id="hexgrad/Kokoro-82M"` to `KPipeline` to silence the "defaulting repo_id" warning.
- A voice id's first letter is its language: `af_` and `am_` are American female and male, `bf_` and `bm_` British.
- `af_heart` is the default.
  Others tried: `af_bella`, `am_michael`, `am_fenrir`, `bf_emma`, `bm_george`, `bm_lewis`.

## Pronunciation

Kokoro reads the text literally.
Respell what it gets wrong: `Kubernetes` as `koo-ber-NET-eez`, `Herdr` as `herder`, `CLI` as `C L I`, `v2.1` as `version two point one`.
Commas and full stops set the pauses.
