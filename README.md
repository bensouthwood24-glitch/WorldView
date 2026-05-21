# WorldView

A geospatial intelligence dashboard — live flights, satellites, seismic activity, and traffic — running locally with a Node.js proxy backend.

---

## Quick start

### 1. Install dependencies

```bash
cd worldview
npm install
```

### 2. Configure environment

```bash
cp .env.example .env
```

Open `.env` and optionally fill in API credentials (the app works without them — it falls back to simulation).

### 3. Run

```bash
npm start
```

Open **http://localhost:3000** in your browser.

For development with auto-reload:
```bash
npm run dev
```

---

## Data sources

| Feed | Provider | Auth required | Notes |
|---|---|---|---|
| Flights | OpenSky Network | No (anonymous) | Rate-limited to ~10 req/10min anonymous |
| Earthquakes | USGS Earthquake API | No | Free, no key needed |
| Satellites | Celestrak | No | TLE data, updated daily |
| Traffic | Simulated | — | Add TomTom or HERE API for live data |

### Getting better flight data

OpenSky anonymous access is limited. Register free at https://opensky-network.org and add your credentials to `.env`:

```
OPENSKY_USER=youruser
OPENSKY_PASS=yourpass
```

For military/unfiltered ADS-B, sign up at https://adsbexchange.com/data/ and add:

```
ADSBX_API_KEY=yourkey
```

---

## API endpoints

The backend proxy exposes:

```
GET /api/flights              — Live flight positions
GET /api/quakes?period=day    — USGS earthquakes (period: hour|day|week|month)
GET /api/satellites           — Satellite catalog
GET /api/status               — Server health + cache state
```

---

## Project structure

```
worldview/
├── server/
│   └── index.js        — Express proxy server
├── public/
│   ├── index.html      — App shell
│   ├── css/
│   │   └── style.css
│   └── js/
│       ├── globe.js    — 3D globe renderer
│       └── app.js      — Frontend controller
├── .env.example
└── package.json
```

---

## Extending it

- **Add real traffic data**: Sign up at https://developer.tomtom.com (free tier) and add a `/api/traffic` route in `server/index.js`
- **Add Google 3D Tiles**: Get a Maps API key, add CesiumJS, and replace the canvas globe with a `Cesium.Viewer` instance
- **Deploy to a server**: The app is a standard Express app — works on any VPS, Railway, Render, or Fly.io
- **Add authentication**: Drop in `express-session` + `passport` if you want to gate access
