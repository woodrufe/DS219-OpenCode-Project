# AGENTS.md: Project Constraints

This file defines the constraints and guidelines for all work on the Greek & Math Symbol Library project.

## General Constraints

- **All work must stay inside the project directory** (`/home/eamon/github/DS219-OpenCode-Project/`)
- **Serve only on localhost** — no external deployment, no production URLs
- **Zero budget / free open source only** — no paid services, APIs, or hosted dependencies
- **No backend, no model server** — the application is entirely client-side
- **Works offline** after the initial page load (Google Fonts CDN)

## Project Structure

```
/home/eamon/github/DS219-OpenCode-Project/
├── src/greek-math-symbols.html     ← Web application (HTML + CSS + JS)
├── README.md                       ← Documentation with scope sentence
├── SPEC.md                         ← Detailed specification
├── greek-math-symbols.html         ← Root-level entry point
├── LICENSE                         ← License file
└── .git/                           ← Git version control
```

## Development Rules

- **Edit only files inside this project** — do not create files outside `/home/eamon/github/DS219-OpenCode-Project/`
- **Use the src/ layout** — source code lives in `src/greek-math-symbols.html`
- **Document everything in README.md and SPEC.md** — keep them consistent
- **Serve only on localhost** — use `python -m http.server`, `npx serve`, or Docker for local testing
- **No API keys, no model URLs, no external services** — MODEL_URL is N/A (client-side path comparison)
- **Respect the academic aesthetic** — Garamond font, warm color palette, clean layout
- **Maintain the scope sentence** at the top of README.md:
  > Statistics and Data Science students waste time on looking up common math symbols to copy and paste them. The smallest version is one search for a symbol that returns both the symbol and the LaTeX form of that symbol.

## Allowed Tools & Technologies

- **HTML5/CSS3/JavaScript (ES6+)** — vanilla only, no frameworks
- **Google Fonts CDN** — Merriweather + Garamond
- **localStorage** — for history persistence (last 20 symbols)
- **Python http.server** — for local development server
- **Docker** — optional for containerized local serving
- **ripgrep/grep** — for code search within the project

## Prohibited

- ❌ External APIs or model servers (OpenAI, HuggingFace, etc.)
- ❌ Paid services or hosted dependencies
- ❌ Cloud deployment or production URLs
- ❌ Node.js packages requiring `npm install` (except `npx serve` for dev)
- ❌ Files outside this project directory
- ❌ Backend, database, or server-side code

## Local Running Instructions (Exact)

### Method 1: Double-click (no setup)
```bash
# Navigate to project directory
cd /home/eamon/github/DS219-OpenCode-Project

# Double-click src/greek-math-symbols.html to open in your default browser
# Or drag the file into your browser window
```

### Method 2: Python local server (recommended)
```bash
# Navigate to project directory
cd /home/eamon/github/DS219-OpenCode-Project

# Start Python's built-in HTTP server
python -m http.server 8000

# Open http://localhost:8000/src/greek-math-symbols.html in your browser
# Or: http://localhost:8000/greek-math-symbols.html if served from root
```

### Method 3: npx serve (if Node.js installed)
```bash
cd /home/eamon/github/DS219-OpenCode-Project
npx serve src/greek-math-symbols.html
# Opens at http://localhost:5000 automatically
```

### Method 4: Docker (optional)
```bash
# Build
docker build -t greek-math-symbols .

# Run (serves on localhost:80)
docker run -d -p 8080:80 greek-math-symbols

# Visit http://localhost:8080
```

### Verification
After running any of the above, verify the site works by:
1. Opening http://localhost:8000/src/greek-math-symbols.html (or equivalent)
2. Typing `mu` → should show μ + `\mu`
3. Or drawing on the canvas
4. Clicking copy buttons should work via clipboard API
5. History should persist in localStorage