# Kokoro on a new machine

How Kokoro is installed in a project's own virtual environment, and the pitfalls.

## Install

```sh
brew install espeak-ng
uv venv --python 3.12 tts
VIRTUAL_ENV=$PWD/tts uv pip install kokoro soundfile numpy "transformers>=4.40"
VIRTUAL_ENV=$PWD/tts tts/bin/python -m spacy download en_core_web_sm
```

Pin the result in a requirements file.
The model and each voice download from Hugging Face on first use, into `~/.cache/huggingface/hub`.

## Pitfalls

- **Python version.** Kokoro wants 3.10 to 3.12.
  macOS ships 3.9.6, so uv installs 3.12 for the virtual environment alone, and the system Python stays as it is.
- **An old `transformers`.** Without a pin, uv resolves `transformers` 4.12.2 from 2021, whose `tokenizers` 0.10.3 needs Rust to build.
  Pinning `transformers>=4.40` gets wheels.
- **The spaCy model.** On first use misaki, Kokoro's phonemizer, downloads `en_core_web_sm` by running `uv pip install`.
  That fails outside an activated virtual environment with "No virtual environment found".
  Install the model up front, as above.
- **The 160-character path limit.** espeak-ng keeps its data path in a 160-byte buffer.
  A virtual environment deep enough that `.../espeakng_loader/espeak-ng-data` passes 160 characters fails with a confusing `phontab: No such file or directory` that points at a GitHub runner path.
  Check the path length before the first call.
