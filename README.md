<p align="center">
  <a href="https://www.bricktrack.dev"><img src="images/banner.png" alt="LEGO Set Search API by BrickTrack" width="100%"></a>
</p>

# LEGO Set Search API

[![Get API key](https://img.shields.io/badge/BrickTrack-Get%20an%20API%20key-111827)](https://www.bricktrack.dev/signup) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.bricktrack.dev/docs) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **BrickTrack LEGO Set Search API** searches BrickTrack's catalog of official LEGO sets by name, theme or the start of a set number, with each set's title, image and rating.

- **Search LEGO Sets** — LEGO sets matching a name, a theme or the start of a set number (up to 20, the biggest first), from BrickTrack's catalog of official sets, to find the set number to track.

Use it to let users pick a LEGO set by name before tracking it, or to look up set numbers from keywords.

| Endpoint | Request | Cost |
|---|---|---|
| [Search LEGO Sets](#search-lego-sets) | `GET /search` | Free |

## Table of contents

- [How it works](#how-it-works)
- [Search LEGO Sets](#search-lego-sets)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why BrickTrack?](#why-bricktrack)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a BrickTrack account](https://www.bricktrack.dev/signup)** and copy your API key from [your account](https://www.bricktrack.dev/app#api).
2. **Call `https://www.bricktrack.dev/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or let BrickTrack email you when a price moves.

```bash
export BRICKTRACK_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Search LEGO Sets

LEGO sets matching a name, a theme or the start of a set number (up to 20, the biggest first), from BrickTrack's catalog of official sets, to find the set number to track. price is null: a set's price is read once it's tracked. Free, limited to 30 searches per hour.

`GET https://www.bricktrack.dev/api/v1/search` · **Free** · [API reference](https://www.bricktrack.dev/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `query` | query | string | ✅ | Keywords |
| `marketplace` | query | string (`com`, `co.uk`, `de`, `fr`) | — | LEGO store, e.g. com for lego.com/en-us |

### Python example

```python
import os

import requests

API_KEY = os.environ["BRICKTRACK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.bricktrack.dev/api/v1/search",
    headers=HEADERS,
    params={
        "query": "millennium falcon",
        "marketplace": "com",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type SearchLegoSets = {
  results?: {
    set_number?: string;
    title?: string;
    image?: string;
    price?: number;
    currency?: string;
    rating?: number;
    reviews_count?: number;
  }[];
};

const headers = { Authorization: `Bearer ${process.env.BRICKTRACK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "query": "millennium falcon",
  "marketplace": "com",
});

const response = await fetch(`https://www.bricktrack.dev/api/v1/search?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SearchLegoSets;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "results": [
    {
      "set_number": "75192",
      "title": "LEGO Star Wars Millennium Falcon 75192",
      "image": "https://www.lego.com/cdn/cs/set/assets/blt75192main/75192.jpg",
      "price": 799.99,
      "currency": "USD",
      "rating": 4.4,
      "reviews_count": 12873
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].set_number` | string | LEGO set number (4 to 7 digits, like 75192), to track or read its history |
| `results[].title` | string | Product title |
| `results[].image` | string | Main product image |
| `results[].price` | number | Always null: a set's price is read once it's tracked |
| `results[].currency` | string | ISO 4217 code of the marketplace |
| `results[].rating` | number | Average rating out of 5 |
| `results[].reviews_count` | integer | Number of reviews |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `BRICKTRACK_API_KEY`.

| Language | `search` |
|---|---|
| cURL (Bash) | [search.sh](examples/curl/search.sh) |
| PHP | [search.php](examples/php/search.php) |
| C# | [Search.cs](examples/csharp/Search.cs) |
| Go | [search.go](examples/go/search.go) |
| Java | [SearchExample.java](examples/java/SearchExample.java) |
| Ruby | [search.rb](examples/ruby/search.rb) |
| Node.js | [search.mjs](examples/nodejs/search.mjs) |

## Use cases

- **Set number lookup** — Turn "Millennium Falcon" into set number `75192`.
- **Set pickers** — Let users search LEGO sets from your app, then track what they choose.
- **Theme browsing** — List the biggest sets of a theme, up to 20 per search.

## Why BrickTrack?

- **A watchlist that runs on its own** — each LEGO set is checked on schedule, from every 5 minutes to every 24 hours depending on the plan.
- **Price history for any set number** — read every price BrickTrack has seen, free and without tracking the set.
- **Alerts by email** — price drops, target prices and sets back in stock.
- **Pay for what you check** — each price check costs 1 credit (about 30 credits a month for a set checked daily) and failed checks are refunded. Free for 50 products.
- **Use it your way** — the same API key works with the REST API, the MCP server and the Chrome extension.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a BrickTrack account](https://www.bricktrack.dev/signup), copy your API key from [your account](https://www.bricktrack.dev/app#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.bricktrack.dev/api/v1`. Keys start with `brk_`.

### How much does it cost?

`GET /search`: Free. BrickTrack is free for 50 products; a product checked daily uses about 30 credits a month and failed checks are refunded. See [BrickTrack pricing](https://www.bricktrack.dev/pricing).

### Is it really free?

Yes, no credit is used. It is limited to 30 searches per hour.

### Why is `price` null?

Search reads BrickTrack's catalog, not the store: a set's price is read once it's tracked.

### Which LEGO stores are supported?

lego.com in the US (`com`), the UK (`co.uk`), Germany (`de`) and France (`fr`), each in its own currency.

### Where do I find the set number?

It is the 4 to 7 digit number on the box and in LEGO links (`75192` for the Millennium Falcon). You can also send the whole LEGO link, or find the set number with `GET /search`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use BrickTrack from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@bricktrack/sdk`](https://www.npmjs.com/package/@bricktrack/sdk) | `npm install @bricktrack/sdk` |
| Python | [`bricktrack`](https://pypi.org/project/bricktrack/) | `pip install bricktrack` |
| Go | [`bricktrack-go`](https://pkg.go.dev/github.com/bricktrackdev/bricktrack-go) | `go get github.com/bricktrackdev/bricktrack-go` |
| .NET | [`BrickTrack`](https://www.nuget.org/packages/BrickTrack) | `dotnet add package BrickTrack` |
| Ruby | [`bricktrack`](https://rubygems.org/gems/bricktrack) | `gem install bricktrack` |
| PHP | [`bricktrack/sdk`](https://packagist.org/packages/bricktrack/sdk) | `composer require bricktrack/sdk` |
| Java | [`bricktrack-java`](https://github.com/bricktrackdev/bricktrack-java) | build from source, see its README |
| CLI | [`@bricktrack/cli`](https://www.npmjs.com/package/@bricktrack/cli) | `npm install -g @bricktrack/cli` |
| MCP server | [`@bricktrack/mcp`](https://www.npmjs.com/package/@bricktrack/mcp) | `npx -y @bricktrack/mcp` |

## Related repositories

- [LEGO Price Tracker API](https://github.com/bricktrackdev/lego-price-tracker-api)
- [LEGO Price History API](https://github.com/bricktrackdev/lego-price-history-api)
- [LEGO Price Alerts API](https://github.com/bricktrackdev/lego-price-alerts-api)
- [All BrickTrack repositories](https://github.com/bricktrackdev)

## Support

- 📚 Read the [API reference](https://www.bricktrack.dev/docs).
- ✉️ Write to [contact@bricktrack.dev](mailto:contact@bricktrack.dev).
- 🔑 [Get your API key](https://www.bricktrack.dev/signup).

---

<p align="center">
  <a href="https://www.bricktrack.dev">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="BrickTrack" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.bricktrack.dev">BrickTrack</a>. Examples are released under the MIT license.</sub>
</p>
