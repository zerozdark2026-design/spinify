# Spinify

A personal Spotify playlist roulette bot for Discord, powered by Cloudflare Workers + D1.

## Features
- Personal Spotify OAuth connections (Authorization Code flow).
- Private playlist selection from each member's Spotify account.
- Manual `/spin` only; no scheduled spins.
- No repeats within a playlist cycle. A new cycle begins after every playable track has been selected.
- Public Song of the Day result in the Discord channel, with an animated wheel embedded directly in the message.
- Private Spotify connection and playlist-management responses; only the spin result is public.
- `/song`, `/history`, `/settings`, `/disconnect`, and `/help`.
- AES-GCM encrypted access/refresh tokens in D1.
- Discord HTTP Interactions signature verification.

## Required Worker bindings
- D1 binding: `DB` → `spinify-production`
- Variables: `DISCORD_APPLICATION_ID`, `DISCORD_PUBLIC_KEY`, `SPOTIFY_CLIENT_ID`
- Secrets: `DISCORD_BOT_TOKEN`, `SPOTIFY_CLIENT_SECRET`, `TOKEN_ENCRYPTION_KEY`

The encryption key must be exactly 32 random bytes encoded as 64 hex characters. Never rotate it unless you intentionally invalidate every stored Spotify connection.

## URLs
- Discord Interactions Endpoint: `https://spinify.zerozdark2026.workers.dev/interactions`
- Spotify Redirect URI: `https://spinify.zerozdark2026.workers.dev/auth/spotify/callback`
- Health: `https://spinify.zerozdark2026.workers.dev/health`
- Register slash commands (after deploy): `https://spinify.zerozdark2026.workers.dev/register-commands`

## First-time setup
1. Apply `migrations/0002_spin_wheels.sql` to the D1 database (the Worker also creates this table defensively).
2. Deploy the Worker with the bindings above.
3. Add the Spotify redirect URI exactly as listed above to the Spotify app settings.
4. Set the Discord Interactions Endpoint URL exactly as listed above.
5. Visit `/register-commands` once to register the slash commands.
6. Install the Discord app into your server with the `bot` and `applications.commands` scopes. No gateway intents are needed.

## Discord bot permissions
The bot only sends messages and embeds and uses interactions. Grant **Send Messages** and **Embed Links**. No Administrator permission, privileged gateway intents, or message-content intent is required.

## Spotify authorization
The bot requests `playlist-read-private` and `playlist-read-collaborative`. It reads playlist metadata and track metadata only; it does not download, play, or redistribute audio.

## Commands
- `/connect` — link your Spotify account.
- `/playlist` — choose one of your playlists.
- `/spin` — manually choose a song without repeats in the current cycle.
- `/song` — show your most recent result.
- `/history` — show your latest ten spins.
- `/settings` — show your connection and selected playlist.
- `/disconnect` — unlink Spotify and erase your stored connection/history.
- `/help` — list all commands.

## Notes
Spotify API access is subject to Spotify's current app-mode, user, and rate-limit rules. Some Spotify playlists or tracks may be unavailable to the Web API. Local files, episodes, unavailable tracks, and entries without a Spotify track ID are skipped.
