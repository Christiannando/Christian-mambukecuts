# Setup Guide - Christian Mambukecuts Game

## Prerequisites

Pastikan Anda sudah menginstall:
- **Godot Engine 4.1+** (Download dari https://godotengine.org/)

## Installation & Running

### 1. Buka Project di Godot
- Buka Godot Engine
- Klik "Open Project"
- Arahkan ke folder `/workspaces/Christian-mambukecuts`
- Klik "Open"

### 2. Run Game
- Tekan **F5** atau klik tombol "Play" di toolbar
- Game akan berjalan dalam viewport

### 3. Kontrol Game

#### Movement
- **W** - Bergerak maju
- **A** - Bergerak ke kiri  
- **S** - Bergerak mundur
- **D** - Bergerak ke kanan
- **SPACE** - Lompat
- **Ctrl** - Sprint (gerak cepat)
- **Shift** - Sneak (gerak pelan-pelan)

#### Kamera
- **Mouse** - Lihat ke kiri/kanan dan atas/bawah
- **ESC** - Toggle mouse capture

#### Interaksi (akan ditambahkan)
- **Left Click** - Hancurkan blok
- **Right Click** - Tempatkan blok
- **E** - Buka inventori

## Project Structure

```
Christian-mambukecuts/
├── project.godot          # Konfigurasi project
├── scenes/
│   └── main.tscn          # Main scene (player + world)
├── scripts/
│   ├── player.gd          # Player controller
│   ├── world.gd           # World & block management
│   └── hud.gd             # UI & HUD
├── GAME_SPECIFICATION.md  # Spesifikasi lengkap
└── README.md
```

## Features saat ini

✅ **Sudah diimplementasi:**
- Player movement (WASD)
- Camera control (mouse)
- Sprint & Sneak
- Jump mechanic
- Basic world dengan blok-blok
- HUD sederhana (Health, Hunger display)
- Ambient lighting & environment

⏳ **Akan dikembangkan:**
- Block placement & breaking
- Inventory system
- Crafting system
- Musuh & AI
- Day/Night cycle
- Chest/Storage system
- Sound effects
- More block types

## Troubleshooting

### Game tidak berjalan
1. Pastikan Godot 4.1+ sudah ter-install
2. Pastikan file `project.godot` ada di root folder
3. Coba File > Reload Project di Godot

### Mouse tidak bekerja
- Tekan ESC untuk toggle mouse capture mode

### Performance rendah
- Kurangi jumlah blok di world.gd
- Pastikan graphics card sudah diupdate

## Development

Untuk menambah fitur baru:
1. Edit script di folder `scripts/`
2. Tekan F5 untuk reload & test
3. Ubah scene di `scenes/main.tscn` jika diperlukan

Silakan modifikasi sesuai kebutuhan!
