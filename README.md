# DreamBuild AI — House Price & Construction Prediction Model

> **Note:** The static `assets/` directory referenced by `index.html` is not yet uploaded to this repository. Add it locally to run the full styled site with scripts and media.

A standalone static frontend web application combining an interactive **house price & construction cost estimator** with a **5-module home planning suite**.

---

## Features

### 1. Prediction Engine (`#dbPredictor`)
- Interactive controls for **built-up area** (sq. ft.), **bedrooms**, **bathrooms**, **floors**, and **locality** (Pune & Bengaluru presets)
- Optional feature toggles: **Solar Optimization**, **Seismic Design**, **Smart Automation**, and **Vastu Layout**
- Live **80% confidence range**, **rate per sq. ft.**, and **cost & material breakdown** (Materials, Labor, Architecture/Permits, Contingency)
- **Forecast chart** (SVG) and downloadable **Prediction Report**
- Currency support (INR / USD / JPY)

### 2. Interactive 5-Module Suite (`#dbSuite`)
- **2D Floor Plan Blueprint Generator** — SVG layout with orientation selector, Vastu score badge, and SVG download
- **BOQ & Materials** — Itemized material and cost cards
- **Professionals Directory** — Filterable list of architects, engineers, and contractors
- **Project Tracker** — Interactive construction milestone checklist
- **Assistant Chat** — Built-in client-side Q&A assistant

### 3. Personalization & Watermark
- Diagonal background watermark and bottom-left badge: **Niranjan Ekshinge**
- Direct contact links inside both the **navigation menu drawer** and the **Contact** section

---

## Tech Stack

- **Frontend:** HTML5, CSS3, Vanilla JavaScript
- **Animations & UI Libraries** (bundled in `assets/script/main.js`):
  - **GSAP + ScrollTrigger** (`3.13.0`)
  - **Lenis** (`1.3.3`) — smooth scrolling
  - **Swiper** — carousels and sliders
- **Media & Graphics:** Inline SVG, WebP images, MP4 hero videos, Google Fonts (`Inter`, `Noto Sans JP`)
- **Local Server:** Zero-dependency **Node.js** HTTP server (`server.js`) with HTTP byte-range streaming for MP4 videos
- **Optional ML Backend (not included):** Designed to connect to a **Python FastAPI** Random Forest API at `http://localhost:8000/api/v1`

---

## Project Structure

```text
dreambuild/
├── index.html                  # Main single-page application
├── server.js                   # Zero-dependency Node.js local server (port 3000)
├── run.bat                     # Windows launcher script (starts server + opens browser)
├── start.bat                   # Shortcut calling run.bat
├── README.md                   # Project documentation
└── assets/
    ├── css/
    │   ├── style.css           # Base layout & template styles
    │   ├── predictor.css       # Prediction engine styles
    │   └── dreambuild-suite.css# 5-module suite, watermark & contact styles
    ├── script/
    │   ├── main.js             # Animations, Lenis, GSAP & Swiper
    │   ├── predictor.js        # ML API client + offline fallback estimator (bundled)
    │   └── dreambuild-suite.js # 5-module interactive suite logic (bundled)
    ├── img/                    # SVG icons/graphics & WebP images
    ├── video/                  # Hero MP4 videos (mv_wide.mp4, mv_narrow.mp4) & poster
    └── pdf/                    # partner.pdf
```

---

## Running Locally

### Prerequisites
- **Node.js** (https://nodejs.org/)

### Windows (Quick Start)
Double-click **`start.bat`** (or `run.bat`). It starts the local HTTP server and automatically opens `http://localhost:3000/` in your default browser.

### Any OS (Terminal)
```bash
node server.js
```
Then open `http://localhost:3000/`. If port `3000` is busy, the server automatically increments to the next available port.

> **Note — Offline Fallback Mode:** This share package contains the frontend only and does not include the FastAPI ML backend (`house-price-backend`). When `http://localhost:8000/api/v1` is unreachable, the predictor automatically runs in **Offline Fallback Mode** using a local client-side estimate (₹5,400 / sq. ft. baseline).

---

## Deploying to GitHub Pages

1. Upload `index.html`, `README.md`, and the entire `assets/` folder to your repository.
   - You can skip `server.js`, `run.bat`, and `start.bat` (those are only for local use).
   - Note: `assets/video/mv_wide.mp4` is **~28 MB**, which exceeds GitHub's 25 MB browser-upload limit. Use **Git CLI** or **GitHub Desktop** to push the full folder (or compress/host the video externally).
2. In GitHub, go to **Settings → Pages**.
3. Under **Build and deployment**, select **Deploy from a branch**, pick `main` / `/ (root)`, and click **Save**.
4. Your live site will be available at `https://<your-username>.github.io/<repo-name>/`.

---

## Contact

- **Name:** Niranjan Ekshinge
- **Email:** [niranjanekshinge.en@gmail.com](mailto:niranjanekshinge.en@gmail.com)
- **Phone:** [9270969572](tel:9270969572)

---

## Attribution Note

The underlying showcase template layout, metadata, and several media assets are derived from Osaka Gas Urban Development's **NEXT21 / TRANS×HOME** site (`ogud.co.jp/urbanex/next21/`). Replace third-party branding, metadata, PDF, images, and videos with your own assets before commercial or public redistribution.
