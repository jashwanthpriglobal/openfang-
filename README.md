# OpenFang Docker + Discord Setup

This repo is set up to run OpenFang with Docker and manage provider secrets from inside the app.

Connect Discord after the app is running. Once Discord is connected, you can manage provider keys and restart the app from the Discord channel.

## Requirements

- Docker Desktop
- A Discord bot/token if you want Discord control
- A provider API key such as OpenAI if you want model access

## Start With Docker

From this repo root:

```powershell
cd D:\PR1SM\test\openfang
docker compose up --build -d
```

Open:

```text
http://localhost:4200
```

The container stores persistent data in `/data` using the `openfang-data` Docker volume.

## Connect Discord

After the app is up:

1. Open `http://localhost:4200`
2. Connect/configure Discord in OpenFang
3. Make sure your Discord bot is online
4. Use the Discord commands below in the channel

Important:

- Provider keys and channel tokens are intended to be managed by OpenFang and stored in `/data/secrets.env`
- They are not injected by default through `docker-compose.yml`
- This means key changes made from the app persist across container restarts

## Docker Commands

Use these on the host machine:

```powershell
docker compose up --build -d
docker compose ps
docker compose logs -f openfang
docker compose restart openfang
docker compose stop openfang
docker compose start openfang
docker compose down
```

What they do:

- `up --build -d`: build and start the app
- `ps`: show container status
- `logs -f openfang`: follow app logs
- `restart openfang`: restart the running app container
- `stop openfang`: stop the container
- `start openfang`: start the stopped container
- `down`: stop and remove the compose stack

## Discord Commands

Use these after Discord is connected.

### Provider Status

```text
/providers
/models
```

- `/providers`: list providers and whether they are configured
- `/models`: list available models

### Provider Key Management

```text
/provider set-key openai sk-...
/provider off openai
/provider remove-key openai
```

- `/provider set-key <provider> <key>`: save or overwrite a provider key
- `/provider off <provider>`: turn a provider off by removing its saved key
- `/provider remove-key <provider>`: remove the saved key explicitly

Current behavior:

- `/provider off openai` and `/provider remove-key openai` do the same thing right now
- To turn a provider back on, save the key again with `/provider set-key`

### App Control From Discord

```text
/app restart
```

- `/app restart`: gracefully exits the app process; Docker brings it back because the compose service uses `restart: unless-stopped`

Current limitation:

- `/app stop` and `/app start` are not real Docker controls from inside the container
- Use host-side Docker commands instead:

```powershell
docker compose stop openfang
docker compose start openfang
```

## Browser Support

The Docker image now includes Chromium and sets:

```text
CHROME_PATH=/usr/bin/chromium
```

So browser tools such as `browser_navigate` can run inside the container after a rebuild.

If you changed the image and need to refresh everything:

```powershell
docker compose up --build -d --force-recreate
```

## Notes

- Delete Discord messages that contain raw API keys after using `/provider set-key`
- Provider/admin Discord commands are intended for trusted users
- If RBAC is enabled, these admin commands require an owner-level binding
