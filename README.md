# Amesio

[![Gem](https://img.shields.io/gem/v/amesio)](https://rubygems.org/gems/amesio)

Official Amesio Ruby SDK.

📖 **[Documentation](https://amesio.com/business/docs/sdks/ruby)** · 📦 **[RubyGems](https://rubygems.org/gems/amesio)** · 🐙 **[Source](https://github.com/amesio/amesio-ruby)**

## Install

On **RubyGems**: [`amesio`](https://rubygems.org/gems/amesio)

```bash
gem install amesio
```

## Supported runtimes

Ruby 3.3 or later (the gemspec's `required_ruby_version`).

## Quick start

```ruby
require "amesio"

client = Amesio::Client.new(api_key: ENV.fetch("AMESIO_API_KEY"))

result = client.send_command(Amesio::Commands::ClientV1UsersWhoamiCommand.new)

puts result.body
```

`Amesio` gives the latest API version, the same as `Amesio::V1` today. Name `Amesio::V1` to stay on that version when
a later one ships.

The client talks to `https://api.amesio.com` unless you pass `endpoint:`.

## Authentication

| Option | Sent as | For |
|---|---|---|
| `api_key:` | `X-API-Key: <key>` | Server-side code acting for your own workspace. Never ship a key to a browser or an app. |
| `access_token:` | `Authorization: Bearer <token>` | An app's OAuth access token, for workspaces and people who installed it. |

An API key cannot book, move or cancel a booking, charge, or add a client: those take an app's access token.

To use another credential for one request, give it to `send_command`:

```ruby
result = client.send_command(
  Amesio::Commands::ClientV1UsersWhoamiCommand.new,
  access_token: "<user-access-token>"
)
```

A credential given to `send_command` (`api_key:` or `access_token:`, not both) replaces the client's for that request
only.

## Errors

`send_command` raises a typed error on a non-2xx answer (pass `raise_on_error: false` to get the result instead):
`ValidationError` (400), `UnauthorizedError` (401), `ForbiddenError` (403), `NotFoundError` (404), `ConflictError`
(409), `RateLimitError` (429) and `ServerError` (5xx), all under `Amesio::AmesioError`.

```ruby
begin
  client.send_command(
    Amesio::Commands::ClientV1WorkspacesReadWorkspaceBookingCommand.new(
      params: { workspaceId: "<workspace-id>", bookingId: "<booking-id>" }
    )
  )
rescue Amesio::NotFoundError => e
  puts "not found (#{e.status_code})"
end
```

## Pagination

A list answers `{ "items" => [...], "nextCursor" => "..." }`. Send the same command again with `cursor` set to
`nextCursor` until it is absent:

```ruby
cursor = nil

loop do
  query = { limit: 100 }
  query[:cursor] = cursor if cursor

  page = client.send_command(
    Amesio::Commands::ClientV1WorkspacesReadWorkspaceBookingsCommand.new(
      params: { workspaceId: "<workspace-id>" },
      query: query
    )
  ).body

  page["items"].each { |booking| puts booking["id"] }

  cursor = page["nextCursor"]
  break unless cursor
end
```

For every operation, see the [documentation](https://amesio.com/business/docs/sdks/ruby).

## Telemetry

Every request this SDK sends carries an `X-User-Agent` header naming the SDK and its version, for example
`amesio-ruby/1.0.0`. Nothing else about
the machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables,
installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps
only aggregate counts per software name and version, never stored with your account, API key or IP address. See the
[Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, pass `telemetry_disabled: true` when you create the client, or set the environment variable
`AMESIO_TELEMETRY_DISABLED=1`.

For example:

```ruby
client = Amesio::Client.new(
  api_key: ENV.fetch("AMESIO_API_KEY"),
  telemetry_disabled: true
)
```

## License

[Apache 2.0](https://github.com/amesio/amesio-ruby/blob/main/LICENSE)
