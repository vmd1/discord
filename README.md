# mautrix-discord

## About this fork

A fork of [mautrix/discord](https://github.com/mautrix/discord), based on upstream's
`megadiscord` branch: the rewrite on [bridgev2][bridgev2], which has the provisioning API
(`/_matrix/provision/v3/...`) that upstream's legacy `main` lacks. Upstream calls that branch
work in progress, and so is this. The fork's default branch is `bridgev2`.

Differences from upstream `megadiscord`:

* The Dockerfile builds `cmd/mautrix-discord`.
* GitHub Actions tests and publishes `ghcr.io/vmd1/discord` (amd64 and arm64).
* Stale tests are fixed or skipped.

### Running it

Generate a config with `mautrix-discord -e`; the legacy (v0.7.x) config layout is not converted.
A legacy v0.7.x database is migrated on first start (take a backup first). If that database used
end-to-bridge encryption, set `encryption.pickle_key: maunium.net/go/mautrix-whatsapp`,
the key the legacy bridge used. Licensed under the AGPL, like upstream.

[bridgev2]: https://github.com/mautrix/go/tree/main/bridgev2

A Matrix-Discord puppeting bridge based on [discordgo](https://github.com/bwmarrin/discordgo).

## Documentation
All setup and usage instructions are located on [docs.mau.fi]. Some quick links:

[docs.mau.fi]: https://docs.mau.fi/bridges/go/discord/index.html

* [Bridge setup](https://docs.mau.fi/bridges/go/setup.html?bridge=discord)
  (or [with Docker](https://docs.mau.fi/bridges/general/docker-setup.html?bridge=discord))
* Basic usage: [Authentication](https://docs.mau.fi/bridges/go/discord/authentication.html),
  [Relaying with webhooks](https://docs.mau.fi/bridges/go/discord/relay.html)

### Features & Roadmap
[ROADMAP.md](https://github.com/mautrix/discord/blob/main/ROADMAP.md)
contains a general overview of what is supported by the bridge.

## Discussion
Matrix room: [#discord:maunium.net](https://matrix.to/#/#discord:maunium.net)
