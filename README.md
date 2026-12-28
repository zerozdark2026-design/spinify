# Spinify

A personal Spotify playlist roulette bot for Discord, powered by Cloudflare Workers and D1.

## Features
- Two slash commands only: `/setup` and `/spin`.
- Each Discord member connects their own Spotify account privately.
- `/setup` connects Spotify, selects a playlist, and provides a Disconnect Spotify button.
- `/spin` manually chooses a song and posts a public result showing who spun.
- No repeats within a playlist cycle; a new cycle begins after every playable track has been selected.
- The result includes a link to a separate animated wheel page and a Spotify listening link.
- Spotify access and refresh tokens are encrypted with AES-GCM before storage.
- Discord HTTP Interactions signature verification with a five-minute timestamp window.
- Worker logs and traces are enabled.
- No scheduled or automatic spins.

## Required Worker bindings
- D1 binding: `DB` → `spinify-production`
- Variables: `DISCORD_APPLICATION_ID`, `DISCORD_PUBLIC_KEY`, `SPOTIFY_CLIENT_ID`
- Secrets: `DISCORD_BOT_TOKEN`, `SPOTIFY_CLIENT_SECRET`, `TOKEN_ENCRYPTION_KEY`

The encryption key must be exactly 32 random bytes encoded as 64 hex characters. Never rotate it unless you intentionally invalidate every stored Spotify connection.

## URLs
- Discord Interactions Endpoint: `https://spinify.zerozdark2026.workers.dev/interactions`
- Spotify Redirect URI: `https://spinify.zerozdark2026.workers.dev/auth/spotify/callback`
- Health: `https://spinify.zerozdark2026.workers.dev/health`
- Register slash commands: `https://spinify.zerozdark2026.workers.dev/register-commands`

## First-time setup
1. Apply the SQL migrations in order, or allow the Worker to create its defensive runtime tables.
2. Deploy the Worker with the bindings above.
3. Add the Spotify redirect URI exactly as listed above to the Spotify app settings.
4. Set the Discord Interactions Endpoint URL exactly as listed above.
5. Visit `/register-commands` once to register the two slash commands.
6. Install the Discord app into your server with the `bot` and `applications.commands` scopes.

## Discord permissions
Grant **Send Messages** and **Embed Links**. No Administrator permission, privileged Gateway intents, or message-content intent is required.

## Commands
- `/setup` — connect Spotify, choose a playlist, or disconnect Spotify.
- `/spin` — manually spin the selected playlist and post the public Song of the Day result.

## Data and repeat protection
Spin history and playlist selection are stored per Discord member. Spins are serialized per member and playlist to prevent two simultaneous spins from selecting the same track. The spin wheel link expires after 24 hours. Disconnecting removes that member's Spotify tokens, playlist selection, spin history, cycles, and saved wheel links.

## Spotify authorization
The bot requests `playlist-read-private` and `playlist-read-collaborative`. It reads playlist and track metadata only; it does not download, play, or redistribute audio. Spotify API access is subject to current app-mode, user allowlist, and rate-limit rules. Playlists larger than 1,000 items are rejected rather than silently spinning from an incomplete list. Local files, episodes, and unavailable entries are skipped.
