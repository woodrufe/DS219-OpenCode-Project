Statistics and Data Science students waste time on looking up common math symbols to copy and paste them. The smallest version is one search for a symbol that returns both the symbol and the LaTeX form of that symbol.

# Greek & Math Symbol Library

A web tool for statistics and data science students to quickly find and copy common mathematical symbols by typing the name or drawing the symbol.

---

## AGENTS.md — Project Constraints

All work on this project must follow the guidelines in `AGENTS.md`. Key constraints:

- All work stays inside this project directory
- Serve only on localhost — no external deployment
- Zero budget: free/open source only
- No backend, no model server — client-side only
- Works offline after page load
- `MODEL_URL` is N/A (hand-crafted SVG path comparison in the browser)

Refer to `AGENTS.md` for full constraints before making changes.

---

## Prerequisites

- Any modern web browser (Chrome, Firefox, Safari, Edge)
- No installation required
- Internet connection only for first load (Google Fonts CDN)
- No account, backend, or API keys required
- Works offline after page loads

### Environment Variables / Settings

- **MODEL_URL**: Not applicable — symbol recognition uses hand-crafted SVG path comparison in the browser
  - *Default*: N/A (client-side only, no model server required)
- **API_BASE_URL**: Not applicable (no backend)
- The application runs entirely client-side with zero external dependencies beyond Google Fonts

---

## Building and Running

### Without Container (Recommended / Simple)

No build step required. The project is a single static HTML file.

```bash
# 1. Navigate to project directory
cd /home/eamon/github/DS219-OpenCode-Project

# 2. Choose one of these methods:

# Method A: Double-click (no setup needed)
open src/greek-math-symbols.html
# Or drag the file into your browser window

# Method B: Python local server (recommended for full features)
python -m http.server 8000
# Then visit: http://localhost:8000/src/greek-math-symbols.html

# Method C: npx serve (if Node.js installed)
npx serve src/greek-math-symbols.html
# Opens at http://localhost:5000
```

### With Container (Podman)

Optional Podman for containerized local development. Podman is a drop-in replacement for Docker that works similarly.

```dockerfile
# Dockerfile (compatible with both Docker and Podman)
FROM nginx:alpine
WORKDIR /usr/share/nginx/html
COPY src/greek-math-symbols.html /usr/share/nginx/html/
EXPOSE 80
```

Build and run with Podman:

```bash
# Build the image
podman build -t greek-math-symbols .

# Run the container (serves on localhost:8080)
podman run -d -p 8080:80 greek-math-symbols
# Then visit: http://localhost:8080
```

### Development

- Edit `src/greek-math-symbols.html` — changes are immediate in the browser
- No build step, no compilation, no transpilation
- Edit and refresh the browser to see changes
- All work must stay inside this project directory (see AGENTS.md)

### Containerfile

A `Containerfile` is available in the project root for Podman-based builds. It uses a multi-stage build with nginx to serve the static HTML file:

```bash
# Build the image
podman build -t greek-math-symbols .

# Run the container (serves on localhost:8080)
podman run -d -p 8080:80 greek-math-symbols

# Visit: http://localhost:8080
```

See the `Containerfile` at the project root for the full definition.

---

## How to Use the Website

### Example 1: Typing a Symbol Name

1. Open the website in your browser (localhost example: http://localhost:8000/src/greek-math-symbols.html)
2. **Type** `mu` (or any of: `alpha`, `pi`, `sum`, `integral`, `sigma`, `theta`, etc.) into the text input
3. Press **Enter** or click the result
4. The symbol **μ** appears with LaTeX code `\mu` beside it
5. Click **"📋 Copy Unicode"** to copy the character
6. Click **"📋 Copy LaTeX"** to copy `\mu` to your clipboard

**Result:** You can now paste `μ` into your statistics document, or paste `\mu` into your Rmd file.

### Example 2: Drawing a Symbol

1. Use your mouse or finger to draw on the canvas area
2. Draw something resembling the Greek letter or math symbol
3. The recognition algorithm compares your drawing against the template shapes
4. If matched, the symbol appears with its Unicode and LaTeX code
5. Click the copy buttons as needed

**Example:** Draw a shape resembling a triangle ∇ or a summation ∑, and the matching symbol appears.

### Example 3: Using History

1. After selecting a symbol, it's saved to the "Recently Used" section
2. Click any history item to quickly reuse it
3. History persists in localStorage across browser sessions (last 20 symbols)

---

## Symbol Categories Supported

| Category | Symbols |
|----------|---------|
| Greek lowercase | α β γ δ ε ζ η θ ι κ λ μ ν ξ ο π ρ σ ς τ υ φ χ ψ ω |
| Greek uppercase | Α Β Γ Δ Ε Ζ Η Θ Ι Κ Λ Μ Ν Ξ Ο Π Ρ Σ Τ Υ Φ Χ Ψ Ω |
| Statistics | ∑ ∏ ∫ ∂ ∇ ∞ ∅ ∈ ∉ ⊂ ⊃ ⊆ ⊇ ∪ ∩ |
| Logic | ∧ ∨ → ← ⇒ ⇔ ¬ ∃ ∀ |
| Math | √ △ ⟂ ∥ ℝ ℂ → ← ↑ ↓ |

---

## Files in this Repository

| File | Purpose |
|------|---------|
| `src/greek-math-symbols.html` | Complete web application (HTML + CSS + JS) |
| `README.md` | This documentation |
| `SPEC.md` | Detailed specification document |
| `AGENTS.md` | Project constraints and guidelines |
| `greek-math-symbols.html` | Root-level entry point |
| `LICENSE` | License file |

---

## Technical Notes

- **Zero external dependencies** — single HTML file with embedded CSS and JavaScript
- **Google Fonts CDN** only (Merriweather + Garamond)
- **No model server required** — all recognition is client-side path comparison
- **localStorage** used for history persistence (last 20 symbols)
- **Responsive design** — works mobile and desktop
- **`prefers-reduced-motion`** respected
- **Clipboard API** with textarea fallback for maximum compatibility
- **No build step** — edit HTML, refresh browser
- **Serve only on localhost** — per AGENTS.md constraints