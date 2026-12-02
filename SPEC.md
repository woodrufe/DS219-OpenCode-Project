# SPEC: Greek & Math Symbol Library

## 1. Overview

**Problem:** Statistics and Data Science students waste time looking up common math symbols to copy and paste them.

**Solution:** A web tool where one search (by name or drawing) returns both the Unicode symbol and its LaTeX code for immediate copying.

## 2. MVP: What It Does

The Minimum Viable Product includes:

### Input Methods
- **Type the name**: Enter symbol names like `alpha`, `mu`, `pi`, `sum`, `integral`, `rhoCorr`, etc.
- **Draw the symbol**: Use mouse or touch on the canvas to draw the symbol shape

### Symbol Database
- All 24 lowercase Greek letters: α β γ δ ε ζ η θ ι κ λ μ ν ξ ο π ρ σ ς τ υ φ χ ψ ω
- All 24 uppercase Greek letters: Α Β Γ Δ Ε Ζ Η Θ Ι Κ Λ Μ Ν Ξ Ο Π Ρ Σ Τ Υ Φ Χ Ψ Ω
- Statistics symbols: ∑, ∏, ∫, ∂, ∇, ∞, ∅, ∈, ∉, ⊂, ⊃, ⊆, ⊇, ∪, ∩
- Logic symbols: ∧, ∨, →, ←, ⇒, ⇔, ¬, ∃, ∀
- Other math: √, △, ⟂, ∥, ℝ, ℂ, →, ←, ↑, ↓, ⊕, ⊗, ⊘, ⊙

### Output
- **Unicode character** displayed large for copy-pasting into documents
- **LaTeX code** (e.g., `\alpha`, `\mu`, `\sum`, `\int`) for use in Rmd/LaTeX files
- **One-click copy** for both Unicode and LaTeX to clipboard
- **Usage history**: Recently used symbols saved to localStorage (last 20 entries, persists across sessions)

### Aesthetic
- Academic theme: Garamond serif font, warm color palette (#8b5a2b accent, #faf8f5 bg)
- Clean, readable layout suitable for student use

### Technical Constraints
- **Zero external dependencies** (besides Google Fonts CDN)
- **Client-side only**: No backend, works offline after initial load
- **Responsive**: Works on desktop and mobile
- **Respects `prefers-reduced-motion`**

## 3. MVP: What It Does NOT Do

Out of scope for the initial MVP:

- ❌ Machine learning model for symbol recognition (uses hand-crafted SVG path comparison instead)
- ❌ Search/filter by category beyond the built-in database
- ❌ User accounts or cloud sync (history only persists via localStorage on current device)
- ❌ Export/save symbol lists
- ❌ Dark mode / theming switching (fixed academic aesthetic)
- ❌ Audio feedback or haptic responses
- ❌ Multi-language support (English only)
- ❌ Printing or export features
- ❌ Symbol preview in different fonts/sizes beyond the display area
- ❌ Keyboard shortcuts beyond Enter to submit typed name
- ❌ Undo/redo for drawing

## 4. How a User Runs It

### Requirements
- Any modern web browser (Chrome, Firefox, Safari, Edge)
- No installation required
- Internet connection only for first load (Google Fonts)

### Steps
1. Open `greek-math-symbols.html` in a browser
   - Can be double-clicked to open in default browser, or served via `python -m http.server` or `npx serve`
2. Two options appear:
   - **Type**: Enter a symbol name in the text input and press Enter
   - **Draw**: Use mouse/finger on the canvas area
3. The matching symbol appears with:
   - Large Unicode character
   - LaTeX code beside it
4. Click the copy buttons to copy either format to clipboard
5. Recently used symbols appear in the history section at the bottom

### Development / Local Running
```bash
# Using Python
cd /path/to/project
python -m http.server 8000
# Then visit http://localhost:8000/greek-math-symbols.html

# Using npx serve (if Node.js installed)
npx serve greek-math-symbols.html
```

### Building/Distribution
- No build step required
- Single HTML file can be copied to any web server or distributed as-is
- Files: `greek-math-symbols.html`, `README.md`, `SPEC.md`

## 5. Language & Framework Choices

### Language
- **HTML5/CSS3/JavaScript (ES6+)** - Standard web technologies

### Why No Framework
- Zero dependency requirement (budget-free constraint)
- Faster load time, simpler deployment
- No build step needed - edit HTML, refresh browser
- Full control over canvas recognition logic
- Works in any environment shared via static file

### Canvas API for Drawing
- Native HTML5 Canvas for drawing input
- Custom path normalization and comparison algorithm (no external ML libraries)
- SVG path data embedded in JavaScript for template matching

### Styling
- CSS Custom Properties (variables) for color theming
- Responsive design with flexible grid layout
- Accessible color contrasts following academic aesthetic

### Storage
- **localStorage** for history persistence (no backend required)
- JSON serialization of symbol keys
- Capped at 20 most recent entries

### Fonts
- **Google Fonts CDN**: Merriweather (body) + Garamond (symbol display)
- Fallback serif fonts system: `Georgia, Cambria, "Times New Roman", Times, serif`

## 6. File Inventory

| File | Purpose |
|------|---------|
| `greek-math-symbols.html` | Complete web application (HTML + CSS + JS) |
| `README.md` | Documentation with scope sentence, features, usage |
| `SPEC.md` | This specification document |