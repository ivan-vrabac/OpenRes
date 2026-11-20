#!/bin/bash
# builds the module (wasm) and the gateway in docker
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
FEAT="--features dev,testclock"; [ -n "$PROD" ] && FEAT=""      # PROD=1: the production build has neither the fake-company reducer nor the test clock
docker run --rm -v stdb_cargo:/usr/local/cargo/registry -v "P:/OpenRes/spike-stdb:/work" -w /work/module rust:1-bookworm sh -c "rustup target add wasm32-unknown-unknown >/dev/null 2>&1; cargo build --release --target wasm32-unknown-unknown $FEAT 2>&1 | grep -E 'Finished|^error' -A9 | head -40"
docker run --rm -v stdb_cargo:/usr/local/cargo/registry -v "P:/OpenRes/spike-stdb:/work" -w /work/gateway rust:1-bookworm sh -c "cargo build --release 2>&1 | grep -E 'Finished|^error' -A9 | head -30"
