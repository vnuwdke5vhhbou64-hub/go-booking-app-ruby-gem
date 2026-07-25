# go-booking-app-ruby-gem

A modular, headless‑first **Ruby booking gem** for multi‑vertical use cases: **bus**, **flights**, **trains**, **cinema/movie tickets**, **events**, **house/nightly stays**, **sports grounds (e.g., cricket)**, and more. It provides end‑to‑end capabilities: catalog & schedules, seat/slot inventory, availability & holds, pricing (fees, taxes, coupons), checkout with payments, ticket issuance, notifications, cancellation & refunds, and export. Ships with in‑memory repositories and test adapters so you can run it immediately.

## Highlights
- **Catalog**: resources (flight, bus, train, cinema screen, house, ground) and offerings (templates)
- **Schedules**: dated departures/shows/nights/slots
- **Inventory**: seats & slots with hold/reserve/commit
- **Availability**: query across verticals with filters
- **Pricing**: base fare + fees + taxes + coupons/promo codes
- **Checkout**: create booking, authorize/capture payment, commit inventory, issue tickets (PNR/codes)
- **Tickets**: per seat/slot/night; export as JSON
- **Notifications**: pluggable (test adapter included)
- **Payments**: pluggable (test adapter included)
- **Tax**: pluggable (flat‑rate adapter included)
- **Cancellation**: policies + refunds

## Quickstart
```bash
bundle install
bundle exec ruby examples/demo_all.rb
```

## Use as a Gem
```ruby
# Gemfile
gem 'atlas_booking', path: '/path/to/atlas_booking'
```

## Status
Reference implementation intended to be extended in production. Replace in‑memory repos and test adapters with your DB, queue, payment provider, tax engine, notifications, and storage.
