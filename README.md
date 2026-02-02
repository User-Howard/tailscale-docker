# Tailscale Docker

Run Tailscale in a Docker container with SSH enabled.

Generate an auth key at [Tailscale Admin Console](https://login.tailscale.com/admin/settings/keys).

Fill in the auth key and other environment variables

```sh
cp .env.example .env
```

Up the service

```sh
docker compose up -d
```

Remove state volume

```sh
docker compose down -v
```
