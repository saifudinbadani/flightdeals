# Flight Deals

A Ruby on Rails web application that automates flight deal discovery. Users can search for flights by entering their travel parameters, and the app queries the Skyscanner API to surface and compare deals.

## Features

- **Flight search** — search by origin, destination, departure/return dates, passengers, and cabin class
- **Skyscanner API integration** — service layer ready for live API data (currently using mock data)
- **Deals management** — browse, create, and manage flight deals
- **Airlines directory** — airlines with nested deal listings
- **Input validation** — airport code normalization, future date enforcement, round-trip logic

## Tech Stack

- **Ruby** 3.4.8
- **Rails** 8.1
- **PostgreSQL** — primary, cache, queue, and cable databases
- **Solid Queue / Solid Cache / Solid Cable** — database-backed background jobs, caching, and WebSockets
- **Tailwind CSS** — styling via `tailwindcss-rails`
- **Hotwire** (Turbo + Stimulus) — SPA-like interactions without heavy JavaScript
- **HTTParty** — HTTP client for external API calls
- **Kamal** — Docker-based deployment

## Getting Started

### Prerequisites

- Ruby 3.4.8
- PostgreSQL
- Bundler

### Setup

```bash
# Install dependencies
bundle install

# Create and migrate the database
bin/rails db:create db:migrate

# Start the development server
bin/dev
```

The app will be available at `http://localhost:3000`.

### Environment Variables

| Variable | Description |
|---|---|
| `SKYSCANNER_API_KEY` | API key for Skyscanner flight search |
| `FLIGHTDEALS_DATABASE_PASSWORD` | PostgreSQL password for production |

## Routes

| Method | Path | Description |
|---|---|---|
| `GET` | `/` | Homepage |
| `GET/POST` | `/search/new` | New flight search |
| `GET` | `/search/:id` | Search results |
| `GET` | `/deals` | All deals |
| `GET` | `/airlines` | Airlines index |

## Running Tests

```bash
bin/rails test
```

## Deployment

This project is configured for deployment with [Kamal](https://kamal-deploy.org/) via Docker. See `config/deploy.yml` for configuration.
