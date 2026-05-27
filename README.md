# RPG Generic Bot — Rails API (MVP)

API backend em Rails + PostgreSQL para organizar one-shots em comunidades Discord (MVP baseado em `requisitos.md`).

## Requisitos

- Ruby (recomendado: RubyInstaller no Windows)
- PostgreSQL

## Configuração local (Windows / PowerShell)

Defina variáveis de ambiente para o banco:

```powershell
$env:DB_HOST="localhost"
$env:DB_PORT="5432"
$env:DB_USER="postgres"
$env:DB_PASSWORD="postgres"
```

Instale gems:

```powershell
bundle install
```

Crie e migre o banco (dev):

```powershell
bundle exec rails db:create db:migrate
```

Crie e migre o banco (test):

```powershell
bundle exec rails db:create db:migrate RAILS_ENV=test
```

## Autenticação (API Token)

Os endpoints (exceto `GET /health` e `GET /up`) exigem:

- Header `Authorization: Bearer <token>`

Para criar um token (o plaintext é exibido uma única vez):

```powershell
bundle exec rake api_tokens:create[default]
```

## Idempotência

Para `POST` críticos, envie:

- Header `Idempotency-Key: <string-única>`

Se o mesmo request for reenviado com o mesmo `Idempotency-Key` (e o mesmo corpo), a API retorna a mesma resposta já registrada.

## Rodar a API

```powershell
bundle exec rails server
```

## Testes

```powershell
bundle exec rspec
```

## Endpoints principais (recorte do MVP)

- `POST /users`
- `POST /communities`
- `GET /communities/by-discord-guild/:discord_guild_id`
- `POST /communities/:community_id/characters`
- `POST /communities/:community_id/sessions`
- `POST /communities/:community_id/sessions/:id/complete`
- `POST /communities/:community_id/sessions/:session_id/participants`
- `POST /communities/:community_id/sessions/:session_id/rewards/grant`

