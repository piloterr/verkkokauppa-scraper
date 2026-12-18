<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Verkkokauppa Scraper API by Piloterr – scrape Verkkokauppa data as JSON" width="100%"></a>
</p>

# Verkkokauppa Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Verkkokauppa Scraper API** lets you extract public data from Verkkokauppa as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Verkkokauppa Product API** — One product on verkkokauppa.com.
- **Verkkokauppa Search API** — Search verkkokauppa.com.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Verkkokauppa Product API](#verkkokauppa-product-api) | `/v2/verkkokauppa/product` | 100 | One product on verkkokauppa.com. query is the full product URL. Prices stay in EUR. Sony WH-1000XM6 is 339 EUR, displayed 339,00, brand Sony, sku 986497, availability in stock. |
| [Verkkokauppa Search API](#verkkokauppa-search-api) | `/v2/verkkokauppa/search` | 100 | Search verkkokauppa.com. query is a keyword such as sony, or a full search URL. Prices stay in EUR. |

## Table of contents

- [How it works](#how-it-works)
- [Verkkokauppa Product API](#verkkokauppa-product-api)
- [Verkkokauppa Search API](#verkkokauppa-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Verkkokauppa Product API

One product on verkkokauppa.com. query is the full product URL. Prices stay in EUR. Sony WH-1000XM6 is 339 EUR, displayed 339,00, brand Sony, sku 986497, availability in stock.

`GET | POST https://api.piloterr.com/v2/verkkokauppa/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full verkkokauppa.com product URL or numeric id. Example: https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta |
| `return_page_source` | boolean | — | Return the shop payload instead of the parsed product. Example: false |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/verkkokauppa/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VerkkokauppaProduct = {
  sku?: string;
  url?: string;
  gtin?: string;
  name?: string;
  brand?: string;
  image?: string;
  price?: number;
  currency?: string;
  description?: string;
  availability?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta",
});

const response = await fetch(`https://api.piloterr.com/v2/verkkokauppa/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VerkkokauppaProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/verkkokauppa/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "sku": "986497",
  "url": "https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta",
  "gtin": "4548736162617",
  "name": "Sony WH-1000XM6 vastamelukuulokkeet, musta",
  "brand": "Sony",
  "image": "https://static.verkcdn.com/images/66/2_986497-3000x3000.jpg",
  "price": 339,
  "currency": "EUR",
  "description": "Koe paras vastamelu, jonka voimanlähteenä on hiljattain kehitetty QN3 HD-vastameluprosessori. Nauti ensiluokkaisesta äänenlaadusta 30 mm:…",
  "availability": "in stock",
  "price_display": "339,00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `sku` | string |  |
| `url` | string |  |
| `gtin` | string |  |
| `name` | string |  |
| `brand` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `currency` | string |  |
| `description` | string |  |
| `availability` | string |  |
| `price_display` | string |  |

## Verkkokauppa Search API

Search verkkokauppa.com. query is a keyword such as sony, or a full search URL. Prices stay in EUR.

`GET | POST https://api.piloterr.com/v2/verkkokauppa/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a full verkkokauppa.com search URL. Example: sony |
| `page` | number | — | Page number, starting at 1. Example: 2 |
| `return_page_source` | boolean | — | Return the shop payload instead of the parsed listing. Example: false |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/verkkokauppa/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "sony",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VerkkokauppaSearch = {
  results?: {
    sku?: string;
    url?: string;
    gtin?: string;
    name?: string;
    brand?: string;
    image?: string;
    price?: number;
    currency?: string;
    description?: string;
    availability?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "sony",
});

const response = await fetch(`https://api.piloterr.com/v2/verkkokauppa/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VerkkokauppaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/verkkokauppa/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "sony"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "sku": "986497",
      "url": "https://www.verkkokauppa.com/fi/product/986497/Sony-WH-1000XM6-vastamelukuulokkeet-musta",
      "gtin": "4548736162617",
      "name": "Sony WH-1000XM6 vastamelukuulokkeet, musta",
      "brand": "Sony",
      "image": "https://static.verkcdn.com/images/66/2_986497-3000x3000.jpg",
      "price": 339,
      "currency": "EUR",
      "description": "Koe paras vastamelu, jonka voimanlähteenä on hiljattain kehitetty QN3 HD-vastameluprosessori. Nauti ensiluokkaisesta äänenlaadusta 30 mm:…",
      "availability": "in stock",
      "price_display": "339,00"
    }
  ],
  "pagination": {
    "next": "https://www.verkkokauppa.com/fi/search/2?query=sony",
    "page": 1,
    "per_page": 24,
    "total_pages": 32,
    "total_results": 762
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].sku` | string |  |
| `results[].url` | string |  |
| `results[].gtin` | string |  |
| `results[].name` | string |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].description` | string |  |
| `results[].availability` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Verkkokauppa plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Verkkokauppa?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/verkkokauppa/product` **100**, `/v2/verkkokauppa/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Verkkokauppa API return?

Each endpoint returns structured JSON: **Verkkokauppa Product** — `sku`, `url`, `gtin`, `name`, `brand`, `image`; **Verkkokauppa Search** — `results[]`, `results[].sku`, `results[].url`, `results[].gtin`, `results[].name`, `results[].brand`.

### How do I paginate Verkkokauppa results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Verkkokauppa is a trademark of its respective owner. This repository is not affiliated with or endorsed by Verkkokauppa. Examples are released under the MIT license.</sub>
