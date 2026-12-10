# Sancho Spawn (`sancho-spawn`)

A lightweight, dynamic **High-Orbit Spawn Matrix** selection system for FiveM featuring a custom NUI location menu and smooth camera transitions.

## 🎥 Preview
* **[Watch Gameplay Showcase on Medal.tv](https://medal.tv/games/gta-v/clips/o6jjoP4cYSEAleHMw?invite=cr-MSx5NGYsNDc4Nzk3NDMz)**

## ✨ Features
* **High-Orbit Camera Matrix:** Smooth aerial camera panning between selectable spawn points across Los Santos and Blaine County.
* **Custom NUI Location Menu:** Clean, responsive HTML/CSS/JS interface (`html/index.html`, `style.css`, `ui.js`) for intuitive location selection.
* **Framework-Friendly Integration:** Engineered without conflicting `provide` overrides so `es_extended` (ESX) and `spawnmanager` communicate cleanly without resource crashes.
* **Lightweight & Optimized:** Minimal client-side footprint with zero idle overhead.

## 📂 File Structure
```text
sancho-spawn/
├── html/
│   ├── index.html
│   ├── style.css
│   └── ui.js
├── client.lua
├── fxmanifest.lua
└── README.md
```

## ⚙️ Installation
1. Download or clone this repository into your server's `resources` folder as `sancho-spawn`.
2. Ensure `spawnmanager` is running on your server (compatible with ESX / `es_extended`).
3. Add the following line to your `server.cfg`:
   ```cfg
   ensure sancho-spawn
   ```
4. Restart your server.

## 🛠️ Tech Stack
* **Client Logic:** Lua (`client.lua`)
* **User Interface:** HTML5, CSS3, Vanilla JavaScript (`NUI`)

---
*Developed by **sancho thevisionary***

