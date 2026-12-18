default: serve-api

serve-api:
    cargo run -- --serve

dev-web:
    cd web && vp dev
