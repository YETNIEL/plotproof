# Architecture — PlotProof MVP

```
Field phone (PWA, offline) -> Next.js web -> FastAPI -> Postgres (Neon)
  GPS polygon -> GFW / Sentinel-2 check (post-2020 loss) -> risk: red/amber/green
  Doc photo -> OCR/summary (AI, cached) -> PDF lot report
```

## Data model (v0.1)
- Farmer(id, name, cooperative, phone)
- Plot(id, farmer_id, polygon GeoJSON, area_ha, created_by, synced_at)
- Lot(id, exporter_id, plots[], status, created_at)
- Check(id, plot_id, loss_after_2020, risk, source, checked_at)
- Report(id, lot_id, pdf_url, created_at)

## MVP scope (30 days, no more)
1. Offline plot capture + sync
2. Deforestation check
3. PDF lot report
4. Auth (exporter login), Amharic + English
Out of scope v0.1: payments inside app (Paddle link), EU importer dashboard, cocoa/sesame, mobile native app.
