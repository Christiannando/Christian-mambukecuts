# Spesifikasi Game - Christian Mambukecuts

## Daftar Isi
1. [Sistem Gerak](#sistem-gerak)
2. [Sistem Kamera & Pandangan](#sistem-kamera--pandangan)
3. [Sistem Interaksi](#sistem-interaksi)
4. [Sistem Inventori](#sistem-inventori)
5. [Sistem Survival](#sistem-survival)
6. [Sistem Crafting](#sistem-crafting)
7. [Sistem Dunia & Lingkungan](#sistem-dunia--lingkungan)
8. [Sistem Audio & Efek](#sistem-audio--efek)
9. [Tujuan Permainan](#tujuan-permainan)
10. [Sistem Item](#sistem-item)
11. [Sistem Penempatan & Penghancuran Blok](#sistem-penempatan--penghancuran-blok)
12. [Sistem Stack & Manajemen Item](#sistem-stack--manajemen-item)
13. [Sistem Drop Item](#sistem-drop-item)
14. [Contoh Item Blok dalam Permainan](#contoh-item-blok-dalam-permainan)
15. [Sistem Tampilan First Person](#sistem-tampilan-first-person)
16. [Perpindahan Mode Kamera](#perpindahan-mode-kamera)
17. [Sistem HUD](#sistem-hud)
18. [Sistem Siang dan Malam](#sistem-siang-dan-malam)
19. [Sistem Musuh](#sistem-musuh)
20. [Sistem AI Musuh](#sistem-ai-musuh)
21. [Sistem Penyimpanan](#sistem-penyimpanan)
22. [Sistem Spawn & Respawn](#sistem-spawn--respawn)
23. [Sistem Cahaya & Kegelapan](#sistem-cahaya--kegelapan)
24. [Sistem Fisika Sederhana](#sistem-fisika-sederhana)
25. [Sistem Bangunan Lanjutan](#sistem-bangunan-lanjutan)
26. [Sistem Kreativitas Pemain](#sistem-kreativitas-pemain)
27. [Sistem Save & Load Dunia](#sistem-save--load-dunia)

---

## Sistem Gerak (Movement System)

Pemain dapat menggerakkan karakter menggunakan tombol:

- **W** → bergerak maju
- **A** → bergerak ke kiri
- **S** → bergerak mundur
- **D** → bergerak ke kanan

Gerakan karakter bersifat real-time, mengikuti arah pandangan kamera sehingga pemain dapat bergerak dengan bebas di dunia 3D.

### Fitur Tambahan Gerak:

- **Sprint (Ctrl):** Mempercepat gerakan dengan mengorbankan stamina
- **Crouch / Sneak (Shift):** Bergerak perlahan untuk menghindari jatuh atau musuh
- **Jump (Spacebar):** Melompat untuk melewati rintangan
- **Fall Damage:** Pemain akan menerima kerusakan jika jatuh dari ketinggian tertentu

---

## Sistem Kamera & Pandangan

- Kamera dikontrol menggunakan mouse
- Gerakan mouse ke kiri/kanan mengubah arah pandang horizontal
- Gerakan mouse ke atas/bawah mengubah arah pandang vertikal
- Mendukung **First Person View (FPP)** dan **Third Person View (TPP)**

---

## Sistem Interaksi (Interaction System)

Pemain dapat berinteraksi dengan dunia menggunakan:

### Klik Kiri Mouse
- Menyerang musuh
- Menghancurkan blok

### Klik Kanan Mouse
- Menempatkan blok
- Menggunakan item
- Membuka pintu, peti, crafting table, dll

---

## Sistem Inventori

- **E** → membuka inventori

### Inventori menyimpan:
- Item
- Alat
- Senjata
- Makanan

### Fitur Tambahan:
- Mendukung hotbar untuk akses cepat saat bermain
- Item dapat dipindahkan
- Item dapat digabung (stack)
- Item dapat digunakan atau dibuang

---

## Sistem Survival

Permainan menerapkan sistem survival yang realistis:

- **Health (HP):** Berkurang jika terkena serangan atau bahaya
- **Hunger:** Pemain harus makan agar tetap bertahan
- **Regenerasi:** HP dapat pulih jika hunger cukup
- **Armor:** Mengurangi damage dari musuh

---

## Sistem Crafting

Pemain dapat membuat item dengan sistem crafting:

- Menggunakan **Crafting Table**
- Resep crafting membutuhkan bahan tertentu
- Mendukung pembuatan:
  - Senjata
  - Alat
  - Armor
  - Item khusus

---

## Sistem Dunia & Lingkungan

- Dunia bersifat **open-world**
- Terdapat **siklus siang dan malam**
- Musuh muncul lebih banyak saat malam
- Lingkungan terdiri dari:
  - Hutan
  - Gunung
  - Gua
  - Desa

---

## Sistem Audio & Efek

- Efek suara langkah kaki
- Suara blok saat dihancurkan atau dipasang
- Musik latar yang menyesuaikan situasi (siang, malam, bertarung)

---

## Tujuan Permainan

Pemain bebas menentukan tujuan:

- Bertahan hidup
- Membangun bangunan
- Menjelajah dunia
- Melawan monster
- Menyelesaikan tantangan

---

## Sistem Item (Item System)

Dalam permainan ini terdapat berbagai jenis item yang memiliki fungsi berbeda-beda.

### a. Item Blok (Block Items)

Digunakan untuk membangun dan membentuk dunia permainan.

**Contoh:**
- Dirt (tanah)
- Stone (batu)
- Wood Planks (kayu olahan)
- Sand (pasir)
- Glass (kaca)
- Cobblestone

**Fitur:**
- Dapat ditambang
- Dapat disimpan di inventori
- Dapat disusun kembali menjadi bangunan

### b. Item Alat (Tools)

Digunakan untuk mempercepat atau mempermudah aktivitas tertentu.

**Contoh:**
- Pickaxe → menambang batu & mineral
- Axe → menebang kayu
- Shovel → menggali tanah & pasir
- Hoe → mengolah lahan pertanian

**Fitur:**
- Durability (daya tahan)
- Tingkat efektivitas sesuai material (kayu, batu, besi, dll)

### c. Item Senjata (Weapons)

Digunakan untuk bertahan dari musuh.

**Contoh:**
- Sword (pedang)
- Bow & Arrow (busur dan panah)
- Shield (perisai)

**Fitur:**
- Damage berbeda
- Kecepatan serangan
- Efek khusus tertentu

### d. Item Konsumsi (Consumable Items)

Digunakan untuk memulihkan kondisi pemain.

**Contoh:**
- Makanan (roti, daging)
- Potion (ramuan)
- Item buff sementara

### e. Item Spesial

Item langka dengan fungsi unik.

**Contoh:**
- Redstone (mekanisme)
- Enchantment Book
- Map
- Torch (obor)

---

## Sistem Penempatan & Penghancuran Blok

Pemain dapat membangun dan menghancurkan blok secara bebas.

### Cara Menaruh Blok

1. Pilih blok dari hotbar
2. Arahkan kursor ke permukaan target
3. Klik kanan mouse untuk menaruh blok

**Aturan Penempatan:**
- Blok hanya dapat ditempatkan pada permukaan yang valid
- Sesuai aturan fisika tertentu (contoh: pasir bisa jatuh)

### Cara Menghancurkan Blok

1. Arahkan kursor ke blok
2. Klik kiri dan tahan untuk menghancurkan

**Faktor Penghancuran:**
- Waktu penghancuran tergantung jenis blok
- Efektivitas alat yang digunakan

### Fitur Bangunan

- Bangunan dapat disusun vertikal maupun horizontal
- Pemain bebas berkreasi tanpa batas
- Mendukung pembangunan:
  - Rumah
  - Benteng
  - Jembatan
  - Mekanisme redstone sederhana

---

## Sistem Stack & Manajemen Item

- Item dapat disusun dalam stack (jumlah maksimal tertentu)
- Item bisa dipindahkan, digabung, dan dibagi
- Inventori memiliki batas slot sehingga pemain harus mengatur item dengan baik

---

## Sistem Drop Item

- Blok yang dihancurkan akan menjatuhkan item
- Musuh dapat menjatuhkan:
  - Loot
  - Item langka
- Item drop dapat diambil dengan mendekatinya

---

## Contoh Item Blok dalam Permainan

Permainan menyediakan berbagai item blok yang dapat dikumpulkan, disimpan, dan digunakan untuk membangun.

### a. Dirt (Tanah)

- Mudah ditemukan di permukaan dunia
- Mudah dihancurkan tanpa alat
- Digunakan untuk:
  - Membuat jalan
  - Menutup lubang
  - Dasar bangunan sementara

### b. Grass Block (Tanah Berumput)

- Variasi dari dirt
- Umumnya berada di area dataran
- Dapat berubah menjadi dirt jika tertutup blok lain

### c. Stone (Batu)

- Banyak ditemukan di bawah permukaan tanah
- Membutuhkan pickaxe untuk ditambang dengan efektif
- Digunakan sebagai:
  - Bahan bangunan kuat
  - Bahan dasar crafting

### d. Cobblestone

- Hasil dari penghancuran stone
- Digunakan untuk:
  - Crafting alat
  - Dinding rumah
  - Furnace

### e. Wood Log (Kayu Gelondongan)

- Didapat dari menebang pohon
- Bahan utama crafting awal permainan
- Dapat diolah menjadi wood plank

### f. Wood Plank (Papan Kayu)

- Hasil olahan kayu
- Mudah dibentuk
- Cocok untuk:
  - Lantai
  - Dinding
  - Atap

### g. Sand (Pasir)

- Biasanya ditemukan di pantai atau gurun
- Memiliki sifat jatuh jika tidak ada penyangga
- Dapat dilebur menjadi glass

### h. Glass (Kaca)

- Transparan
- Digunakan sebagai jendela
- Tidak dapat diambil kembali jika dihancurkan

### i. Torch (Obor)

- Memberikan cahaya
- Mencegah munculnya musuh
- Penting saat eksplorasi gua

---

## Sistem Tampilan First Person (First Person View / FPV)

Permainan mendukung mode First Person, di mana pemain melihat dunia dari sudut pandang karakter secara langsung.

### Fitur First Person View:

- Kamera berada di posisi mata karakter
- Memberikan pengalaman bermain yang lebih realistis dan imersif
- Cocok untuk:
  - Eksplorasi
  - Bertarung
  - Membangun dengan presisi

### Kontrol First Person

- **Mouse** → mengatur arah pandang
- **WASD** → bergerak
- **Klik kiri** → menyerang / menghancurkan blok
- **Klik kanan** → menaruh blok / menggunakan item

### Keunggulan Mode First Person

- Fokus lebih tinggi pada detail lingkungan
- Kontrol lebih akurat saat menaruh blok
- Memberikan sensasi seolah-olah pemain berada di dalam dunia game

---

## Perpindahan Mode Kamera

Pemain dapat berpindah tampilan:

- **First Person** (FPP)
- **Third Person** (TPP - depan & belakang)

Perpindahan mode dilakukan dengan satu tombol, sehingga pemain bebas memilih gaya bermain sesuai kenyamanan.

---

## Sistem HUD (Tampilan Layar Pemain)

Pada layar permainan terdapat HUD (Heads-Up Display) yang membantu pemain memantau kondisi karakter.

### Elemen HUD:

- **Health Bar (Nyawa)** → menunjukkan jumlah HP
- **Hunger Bar (Kelaparan)** → menunjukkan tingkat energi
- **Hotbar** → menampilkan item yang sedang digunakan
- **Crosshair** → membantu menargetkan blok atau musuh

HUD dibuat sederhana dan informatif agar tidak mengganggu permainan.

---

## Sistem Siang dan Malam

Permainan memiliki siklus waktu yang berjalan otomatis.

### Siang hari:

- Aman untuk eksplorasi
- Musuh jarang muncul

### Malam hari:

- Musuh lebih banyak muncul
- Tingkat bahaya meningkat

Siklus ini membuat permainan lebih dinamis dan menantang.

---

## Sistem Musuh (Enemy System)

Permainan menghadirkan berbagai jenis musuh.

### Contoh Musuh:

- Monster jarak dekat
- Monster jarak jauh
- Musuh pasif yang hanya menyerang jika diprovokasi

### Fitur Musuh:

Setiap musuh memiliki:
- HP berbeda
- Damage berbeda
- Drop item tertentu

---

## Sistem AI Musuh

Musuh dilengkapi kecerdasan buatan sederhana:

- Mengejar pemain jika terlihat
- Menyerang saat jarak dekat
- Menghilang saat siang hari (musuh tertentu)

---

## Sistem Penyimpanan (Chest System)

Pemain dapat menyimpan item menggunakan peti (chest).

### Fitur Chest:

- Memiliki kapasitas lebih besar dari inventori
- Item di dalam chest aman
- Bisa digunakan untuk manajemen barang

---

## Sistem Spawn & Respawn

Pemain memiliki titik spawn di dunia permainan.

### Saat Kematian:

- Pemain respawn di titik spawn
- Item bisa jatuh di lokasi kematian
- Spawn dapat diatur ulang menggunakan item tertentu

---

## Sistem Cahaya & Kegelapan

- Area gelap berbahaya
- Musuh muncul di tempat minim cahaya
- Obor dan sumber cahaya sangat penting
- Pemain harus menciptakan cahaya untuk eksplorasi aman

---

## Sistem Fisika Sederhana

Permainan menerapkan sistem fisika realistis:

- Air mengalir
- Pasir dan kerikil jatuh
- Api dapat menyebar
- Item bisa tenggelam atau mengapung

Fisika ini membuat lingkungan terasa hidup dan interaktif.

---

## Sistem Bangunan Lanjutan

Pemain dapat membangun struktur kompleks:

- Rumah bertingkat
- Jembatan
- Benteng
- Sistem pertahanan

### Fitur Bangunan:

- Blok bisa dihancurkan atau dipindahkan kembali
- Sistem struktur yang konsisten
- Kreativitas tanpa batas

---

## Sistem Kreativitas Pemain

Permainan mendorong kreativitas pemain:

- Dunia bisa dibentuk sesuai imajinasi
- Tidak ada batas gaya bermain
- Setiap pemain bisa punya dunia unik
- Kebebasan penuh dalam eksplorasi dan pembangunan

---

## Sistem Save & Load Dunia

Manajemen permainan yang fleksibel:

- Dunia dapat disimpan otomatis atau manual
- Pemain bisa melanjutkan permainan kapan saja
- Progres tidak hilang
- Dukungan multiple save file

---

## Penutup

Dengan fitur item beragam, penempatan blok bebas, First Person View, HUD lengkap, musuh, siang-malam, dan sistem fisika, permainan ini memberikan pengalaman bermain yang mendalam, menantang, dan kreatif, layaknya dunia sandbox tanpa batas.

Sistem kontrol yang responsif (WASD, mouse, dan klik), managemen inventori yang intuitif, serta mekanik survival yang realistis menciptakan gameplay yang engaging dan adiktif. Pemain bebas menentukan cara bermain mereka, baik bertahan hidup, membangun struktur unik, menjelajahi dunia yang luas, atau sekadar bereksperimen dengan mekanik permainan.

Desain permainan yang fleksibel memungkinkan pemain untuk mempunya pengalaman yang personal dan unik, menciptakan cerita mereka sendiri di dunia sandbox yang tanpa batas.
