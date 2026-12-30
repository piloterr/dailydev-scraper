<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dailydev-scraper"><img src="images/banner.png" alt="daily.dev Scraper API by Piloterr – scrape daily.dev data as JSON" width="100%"></a>
</p>

# daily.dev Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr daily.dev Scraper API** lets you extract public data from daily.dev as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **daily.dev Post API** — Get a daily.dev post by URL, slug or id: title, summary, source, tags, upvotes, comment count, reading time and dates.
- **daily.dev Search API** — List developer posts from a public daily.dev tag, source or squad feed, by keyword or URL: title, slug and post link.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [daily.dev Post API](#dailydev-post-api) | `/v2/dailydev/post` | 100 | Get a daily.dev post by URL, slug or id |
| [daily.dev Search API](#dailydev-search-api) | `/v2/dailydev/search` | 100 | List developer posts from a public daily.dev tag, source or squad feed, by keyword or URL |

## Table of contents

- [How it works](#how-it-works)
- [daily.dev Post API](#dailydev-post-api)
- [daily.dev Search API](#dailydev-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## daily.dev Post API

Get a daily.dev post by URL, slug or id: title, summary, source, tags, upvotes, comment count, reading time and dates.

`GET | POST https://api.piloterr.com/v2/dailydev/post` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A daily.dev post URL, slug, or short id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dailydev/post",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "G9eaUKjmn",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DailyDevPost = {
  id?: string;
  url?: string;
  slug?: string;
  tags?: string[];
  image?: string;
  title?: string;
  author?: Record<string, unknown>;
  domain?: string;
  source?: {
    id?: string;
    url?: string;
    name?: string;
    source_type?: string;
  };
  content?: unknown;
  summary?: string;
  upvotes?: number;
  language?: string;
  post_type?: string;
  read_time?: number;
  updated_at?: string;
  description?: string;
  awards_count?: number;
  outbound_url?: string;
  published_at?: string;
  reposts_count?: number;
  comments_count?: number;
};

const params = new URLSearchParams({
  "query": "G9eaUKjmn",
});

const response = await fetch(`https://api.piloterr.com/v2/dailydev/post?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DailyDevPost;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dailydev/post
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "G9eaUKjmn"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "G9eaUKjmn",
  "url": "https://daily.dev/posts/it-s-not-just-you-next-js-is-getting-harder-to-use-g9eaukjmn",
  "slug": "it-s-not-just-you-next-js-is-getting-harder-to-use-g9eaukjmn",
  "tags": [
    "webdev",
    "javascript"
  ],
  "image": "https://media.daily.dev/image/upload/f_auto,q_auto/v1/posts/81d55701239ebf0dd53f2b029f13e910?_a=AQAEuiZ",
  "title": "It’s not just you, Next.js is getting harder to use",
  "author": null,
  "domain": "dev.to",
  "source": {
    "id": "devto",
    "url": "https://daily.dev/sources/devto",
    "name": "DEV",
    "source_type": "machine"
  },
  "content": null,
  "summary": "Next.js' App Router has two major problems that make it difficult to adopt. The Pages Router was simpler and had file-based routing. The …",
  "upvotes": 183,
  "language": "en",
  "post_type": "article",
  "read_time": 7,
  "updated_at": "2024-05-16T07:10:12.791Z",
  "description": "I wrote a blog post the other day about how Next.js Middleware can be useful for working around some... Tagged with react, nextjs, javasc…",
  "awards_count": 0,
  "outbound_url": "https://api.daily.dev/r/G9eaUKjmn",
  "published_at": "2024-05-16T07:10:13.316Z",
  "reposts_count": 0,
  "comments_count": 29
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Short id of the post. |
| `url` | string | daily.dev URL of the post. |
| `slug` | string | Slug used in the post URL. |
| `tags` | string[] | Topic tags. |
| `image` | string | Cover image URL, or null. |
| `title` | string | Post title. |
| `author` | object | name, username, url, image and reputation of the author, or null. |
| `domain` | string | Domain of the original article, or null. |
| `source` | object | id, name, url and source_type of the publication, or null. |
| `source.id` | string |  |
| `source.url` | string |  |
| `source.name` | string |  |
| `source.source_type` | string |  |
| `content` | null | Plain text body of the post, or null. |
| `summary` | string | Summary shown by daily.dev, or null. |
| `upvotes` | integer | Number of upvotes. |
| `language` | string | Language code, or null. |
| `post_type` | string | Kind of post, such as article. |
| `read_time` | integer | Reading time in minutes, or null. |
| `updated_at` | string | Last update date, ISO 8601, or null. |
| `description` | string | Short description of the article, or null. |
| `awards_count` | integer | Number of awards, or null. |
| `outbound_url` | string | daily.dev redirect to the original article, or null. |
| `published_at` | string | Date the post was added to daily.dev, ISO 8601. |
| `reposts_count` | integer | Number of reposts, or null. |

## daily.dev Search API

List developer posts from a public daily.dev tag, source or squad feed, by keyword or URL: title, slug and post link.

`GET | POST https://api.piloterr.com/v2/dailydev/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a daily.dev tag, source or squad URL. A keyword is read as the public tag feed of the same name. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dailydev/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "rust",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DailyDevSearch = {
  results?: {
    id?: string;
    url?: string;
    slug?: string;
    tags?: unknown[];
    image?: unknown;
    title?: string;
    summary?: unknown;
    upvotes?: unknown;
    source_url?: unknown;
    author_name?: unknown;
    source_name?: unknown;
    published_at?: unknown;
    comments_count?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "rust",
});

const response = await fetch(`https://api.piloterr.com/v2/dailydev/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DailyDevSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dailydev/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "rust"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "FSygXZnd3",
      "url": "https://daily.dev/posts/rust-day-3-variables-extended-fsygxznd3",
      "slug": "rust-day-3-variables-extended-fsygxznd3",
      "tags": [],
      "image": null,
      "title": "Rust Day 3: Variables extended",
      "summary": null,
      "upvotes": null,
      "source_url": null,
      "author_name": null,
      "source_name": null,
      "published_at": null,
      "comments_count": null
    },
    {
      "id": "fBqnO2eD2",
      "url": "https://daily.dev/posts/experimenting-with-place-sets-fbqno2ed2",
      "slug": "experimenting-with-place-sets-fbqno2ed2",
      "tags": [],
      "image": null,
      "title": "Experimenting with Place Sets",
      "summary": null,
      "upvotes": null,
      "source_url": null,
      "author_name": null,
      "source_name": null,
      "published_at": null,
      "comments_count": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 10,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Posts of the feed: id, title, slug, url, summary, image, upvotes, comments_count, published_at, tags, author_name, source_name, source_url. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].slug` | string |  |
| `results[].tags` | any[] |  |
| `results[].image` | null |  |
| `results[].title` | string |  |
| `results[].summary` | null |  |
| `results[].upvotes` | null |  |
| `results[].source_url` | null |  |
| `results[].author_name` | null |  |
| `results[].source_name` | null |  |
| `results[].published_at` | null |  |
| `results[].comments_count` | null |  |
| `pagination` | object | page (always 1), per_page (number of posts returned), total_results, total_pages and next (all null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Post | Search |
|---|---|---|
| cURL (Bash) | [`post`](examples/curl/post.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`post`](examples/php/post.php) | [`search`](examples/php/search.php) |
| C# | [`post`](examples/csharp/Post.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`post`](examples/go/post.go) | [`search`](examples/go/search.go) |
| Java | [`post`](examples/java/PostExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`post`](examples/ruby/post.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`post`](examples/nodejs/post.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — daily.dev plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape daily.dev?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/dailydev/post` **100**, `/v2/dailydev/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper) for plans.

### What data does the daily.dev API return?

Each endpoint returns structured JSON: **daily.dev Post** — `id`, `url`, `slug`, `tags`, `image`, `title`; **daily.dev Search** — `results[]`, `results[].id`, `results[].url`, `results[].slug`, `results[].tags`, `results[].image`.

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dailydev-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dailydev-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dailydev-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>daily.dev is a trademark of its respective owner. This repository is not affiliated with or endorsed by daily.dev. Examples are released under the MIT license.</sub>
