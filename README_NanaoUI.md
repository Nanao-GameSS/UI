# Nanao Game Store UI

Panduan penggunaan dan penjelasan untuk **[NanaoUI_TransparencyTabs_MeteorRefined.lua](https://github.com/Nanao-GameSS/UI/blob/main/NanaoUI_TransparencyTabs_MeteorRefined.lua)**.

UI ini adalah contoh antarmuka Roblox bertema navy dan biru. Isinya mencakup jendela yang bisa dipindahkan, tab navigasi, kontrol contoh, pengaturan ukuran, transparansi, serta dekorasi bintang dan meteor.

> **Penting:** script ini adalah **UI sample**, bukan sistem toko atau script gameplay lengkap. Tombol, sakelar, slider, dropdown, dan kolom catatan di tab Contoh dipakai untuk mendemonstrasikan komponen UI. Kontrol contoh belum dihubungkan ke sistem permainan, pembelian, penyimpanan data, atau fungsi gameplay tertentu.

---

## 1. Isi dan fitur utama

- Tampilan gelap navy dengan aksen biru dan teks Source Sans.
- Header bertuliskan **Nanao Game Store**, monogram **N**, bulan sabit, 44 bintang kecil yang tersebar acak, dan indikator status.
- Jendela utama dapat dipindahkan dengan menahan area header selain tombol di sisi kanan.
- Tombol minimize menyembunyikan jendela dan menampilkan tombol kecil **N** di sisi kiri layar.
- Tombol **N** dapat diklik untuk membuka UI lagi atau ditahan dan digeser untuk memindahkan posisinya.
- Tombol destroy menghapus UI dari layar.
- Tiga tab: **Beranda**, **Contoh**, dan **Tampilan**.
- Komponen contoh: tombol, toggle, slider, dropdown, dan TextBox.
- Pengaturan ukuran menu dari **10% sampai 500%**, dengan nilai awal **100%**.
- Bayangan pratinjau ukuran muncul ketika slider ukuran digeser. Ukuran menu baru diterapkan setelah slider dilepas.
- Pengaturan transparansi area bawah UI dari **0% sampai 80%**, diterapkan secara realtime. Header tetap solid; meteor ikut menyesuaikan transparansi.
- Meteor biru bergerak menyilang dari area kanan/kanan-atas ke kiri-bawah dengan jalur dan variasi gerak acak. Jumlah meteor aktif dibatasi maksimal 36.
- Toggle **Garis tepi** untuk mengubah garis luar jendela utama.
- Toggle **Animasi** untuk mengurangi animasi interaksi dan menyembunyikan lapisan meteor.

## 2. Cara memasang dan menjalankan

### Roblox Studio

1. Buka Roblox Studio dan proyek/game milikmu.
2. Di panel **Explorer**, cari `StarterPlayer`.
3. Buka `StarterPlayerScripts`.
4. Klik kanan `StarterPlayerScripts` → **Insert Object** → **LocalScript**.
5. Buka file `NanaoUI_TransparencyTabs_MeteorRefined.lua`, salin seluruh isinya, lalu tempel ke LocalScript tersebut.
6. Tekan **Play** untuk menjalankan game dan melihat UI di sisi client/player.

Script harus dijalankan sebagai **LocalScript**, bukan Script server biasa, karena menggunakan `Players.LocalPlayer`, input pengguna, dan `PlayerGui`.

### Client-side executor

Script juga memiliki pemeriksaan opsional untuk `gethui()`. Jika fungsi tersebut tersedia di lingkungan client, UI akan mencoba ditempatkan di sana. Jika tidak, UI menggunakan `LocalPlayer.PlayerGui`.

Jalankan script pada sisi client. Tidak diperlukan library UI eksternal, asset gambar, API web, atau module tambahan.

### Menjalankan ulang

Saat dijalankan, script mencari lalu menghapus UI lama bernama `NanaoStoreUI` sebelum membuat UI baru. Karena itu, menjalankan ulang script akan mengganti instance UI versi sebelumnya, bukan menumpuk UI dengan nama yang sama.

---

## 3. Mengenal bagian UI

### Header

Header memuat identitas Nanao, teks kecil **Atur menu sesuai kebutuhan**, bulan sabit, bintang dekoratif, indikator status, tombol minimize (`-`), dan tombol destroy (`X`).

Untuk memindahkan jendela, tahan area header lalu geser mouse atau jari. Area tombol minimize dan destroy tidak termasuk area drag, sehingga tombol tetap bisa ditekan.

Indikator status seperti **Siap**, **Dicoba**, **Aktif**, **Mati**, atau **Tersimpan** hanya memberi umpan balik singkat dari contoh kontrol. Tulisan **Tersimpan** di sini bukan bukti bahwa data disimpan ke file atau DataStore.

### Sidebar dan tab

Pilih salah satu tab di sisi kiri:

| Tab | Isi |
|---|---|
| **Beranda** | Sambutan, tombol Coba, dan petunjuk memindahkan jendela. |
| **Contoh** | Demonstrasi tombol, toggle, slider Volume, dropdown tampilan, dan kolom Catatan. |
| **Tampilan** | Pengaturan ukuran menu, transparansi, preset ukuran, garis tepi, dan animasi. |

Tab aktif ditandai dengan latar yang sedikit lebih terang, garis biru di sisi kiri, dan titik indikator. Konten halaman berganti langsung tanpa menumpuk teks dari tab sebelumnya. Jika isi halaman lebih panjang dari area yang tersedia, gunakan scroll di area konten.

---

## 4. Tutorial kontrol

### A. Minimize dan tombol N

1. Tekan tombol `-` di header.
2. Jendela utama akan mengecil lalu menghilang.
3. Tombol kecil berhuruf **N** akan muncul di sisi kiri layar.
4. **Klik sekali** tombol N untuk membuka UI kembali.
5. **Tahan lalu geser** tombol N untuk memindahkan posisinya. Pergerakan lebih dari sekitar 6 piksel dianggap sebagai drag, sehingga menu tidak terbuka saat tombol sedang dipindahkan.

Posisi jendela utama dipertahankan ketika UI dibuka kembali. Posisi tombol N dibatasi agar tetap berada di dalam area layar.

### B. Destroy

Tekan tombol `X` di header. UI akan menjalankan efek menghilang lalu menghapus `ScreenGui` bernama `NanaoStoreUI`. Untuk menampilkannya lagi, jalankan ulang LocalScript.

### C. Ukuran menu

Buka tab **Tampilan**, lalu cari slider **Ukuran menu**.

- Minimum: **10%**.
- Maksimum: **500%**.
- Nilai awal: **100%**.
- Geser slider untuk melihat bayangan/pratinjau ukuran.
- Lepaskan slider untuk menerapkan ukuran sebenarnya.

Di bawahnya tersedia tombol ukuran cepat: **75%**, **100%**, **125%**, dan **150%**. Menekan preset langsung menerapkan ukuran tersebut.

**Saran:** 75%–150% biasanya lebih mudah digunakan untuk berbagai ukuran layar. Ukuran sangat kecil dapat membuat teks sulit dibaca, sedangkan ukuran sangat besar dapat melewati batas layar. Script tidak otomatis mengecilkan skala agar selalu muat pada viewport.

### D. Transparansi UI

Masih di tab **Tampilan**, gunakan slider **Transparansi UI**.

- Minimum: **0%** (area bawah paling solid).
- Maksimum: **80%** (area bawah lebih tembus pandang).
- Nilai awal: **0%**.
- Perubahan terlihat langsung saat slider digeser.

Slider ini hanya memengaruhi badan/menu bagian bawah, bukan header. Efek meteor di area bawah juga ikut menyesuaikan transparansi. Teks tetap menggunakan warna teksnya sendiri agar tetap terbaca.

### E. Ukuran cepat

Preset yang tersedia adalah 75%, 100%, 125%, dan 150%. Preset menerapkan ukuran langsung tanpa perlu menggeser slider ukuran.

### F. Garis tepi

Toggle **Garis tepi** aktif secara default. Matikan untuk membuat outline luar jendela utama lebih samar; nyalakan kembali untuk menampilkannya.

### G. Animasi

Toggle **Animasi** aktif secara default.

- Saat aktif: transisi UI dan lapisan meteor ditampilkan.
- Saat dimatikan: sebagian besar perubahan UI dibuat langsung tanpa tween dan lapisan meteor disembunyikan.

Bintang dekoratif di header memiliki animasi tersendiri dan tidak dikendalikan oleh toggle meteor ini.

---

## 5. Penjelasan tab Contoh

Tab **Contoh** berisi demonstrasi komponen dasar. Nilai-nilainya tidak mengubah gameplay.

| Komponen | Cara mencoba | Perilaku pada versi ini |
|---|---|---|
| **Tombol – Coba** | Tekan tombol. | Mengubah status header menjadi `Dicoba` sebentar, lalu kembali ke `Siap`. |
| **Contoh sakelar** | Tekan toggle untuk ON/OFF. | Status header berubah menjadi `Aktif` atau `Mati`. Default OFF. |
| **Volume** | Geser slider. | Menampilkan nilai 0–100%; nilai awal 65%. Callback masih kosong, jadi belum mengatur volume game. |
| **Pilih tampilan** | Buka dropdown lalu pilih Standar, Hemat, Maksimal, atau Kustom. | Menampilkan pilihan yang dipilih pada status header untuk sementara. Default `Standar`. |
| **Catatan** | Ketik teks lalu tekan `Simpan`. | Hanya mengubah status header menjadi `Tersimpan` atau `Masih kosong`. Teks belum disimpan secara permanen. |

### Catatan untuk pengembang

Jika ingin menghubungkan kontrol contoh ke fungsi buatan sendiri, gunakan callback pada saat komponen dibuat:

- `makeToggle(..., function(value) ... end)` menerima status boolean `true` atau `false`.
- `makeSlider(..., function(value) ... end)` menerima nilai angka.
- `makeDropdown(..., function(option) ... end)` menerima teks opsi yang dipilih.
- `makeTextInput(..., function(value) ... end)` menerima teks dari TextBox saat tombol Simpan ditekan.
- `makeActionButton(..., function() ... end)` menjalankan callback saat tombol ditekan.

Callback slider `Volume` pada script saat ini sengaja belum diisi. Hubungkan sendiri ke sistem audio/game yang memang ingin dikendalikan.

---

## 6. Pengaturan default

| Pengaturan | Nilai awal | Rentang / pilihan |
|---|---:|---|
| Ukuran menu | 100% | 10–500% |
| Transparansi UI | 0% | 0–80% |
| Garis tepi | ON | ON / OFF |
| Animasi | ON | ON / OFF |
| Toggle contoh | OFF | ON / OFF |
| Volume contoh | 65% | 0–100% |
| Dropdown contoh | Standar | Standar / Hemat / Maksimal / Kustom |
| Meteor aktif | ON mengikuti Animasi | Maksimal 36 meteor aktif |
| Bintang header | 44 partikel | Posisi dan ukuran acak |

Pengaturan pada versi ini tidak disimpan sebagai preferensi permanen. Setelah script dihapus atau dijalankan ulang, UI kembali ke nilai default yang tertulis di script.

---

## 7. Warna dan tampilan

UI menggunakan palet warna yang didefinisikan pada tabel `C` di bagian awal script. Beberapa warna utamanya:

| Nama variabel | Warna | Kode |
|---|---|---|
| `Navy` | Latar jendela | `#070D1C` |
| `Deep` | Header dan permukaan gelap | `#0A1428` |
| `Surface` | Card | `#0F1D33` |
| `Surface2` | Tombol/permukaan sekunder | `#152944` |
| `Blue` | Aksen biru | `#185BA4` |
| `BlueLight` | Biru terang | `#2B77BE` |
| `Cyan` | Sorotan biru muda | `#69AADC` |
| `White` | Teks utama | `#EFF3FA` |

Untuk mengganti tema, ubah nilai warna pada tabel `C`. Sebaiknya pertahankan kontras teks dengan latar agar label dan tombol tetap mudah dibaca.

---

## 8. Cara kerja efek meteor

Meteor dibuat menggunakan objek UI Roblox, bukan video atau gambar eksternal. Setiap meteor mempunyai cahaya, jejak, dan kepala cahaya kecil. Jalur awal dan sudutnya dibuat acak agar tidak terus melewati satu garis yang sama.

- Meteor muncul dari area kanan/kanan-atas.
- Arah gerak diagonal menuju kiri-bawah.
- Durasi gerak dan panjang jejak bervariasi.
- Efek fade-in dan fade-out digunakan agar meteor tidak muncul atau hilang secara mendadak.
- Maksimal **36** meteor dapat aktif bersamaan.
- Lapisan meteor dibatasi di area isi bawah header agar tidak menutupi header.
- Posisi jalur dihitung dari ukuran aktual area UI dan skala jendela.

Jumlah meteor aktif adalah batas maksimum, bukan jumlah yang selalu tampil. Jumlah aktual berubah mengikuti waktu spawn dan selesainya animasi meteor.

---

## 9. Troubleshooting

### UI tidak muncul

- Pastikan script dijalankan sebagai LocalScript atau di lingkungan client-side yang mendukung `Players.LocalPlayer`.
- Pastikan game sudah selesai memuat sebelum LocalScript dijalankan.
- Periksa jendela Output di Roblox Studio untuk melihat error runtime.
- Jangan jalankan sebagai Script server biasa.

### UI muncul lebih dari satu kali

Script menghapus `ScreenGui` bernama `NanaoStoreUI` pada parent yang dipilih sebelum membuat UI baru. Jika ada salinan yang dibuat dengan nama atau parent berbeda, hapus salinan tersebut dari `PlayerGui` atau `gethui()` secara manual.

### Menu terlalu besar atau kecil

Buka tab **Tampilan**, atur slider **Ukuran menu**, lalu lepaskan slider untuk menerapkan ukuran. Gunakan preset 75%, 100%, 125%, atau 150% sebagai titik awal.

### Meteor tidak terlihat

Pastikan toggle **Animasi** dalam keadaan ON. Lapisan meteor juga disembunyikan ketika animasi dimatikan. Meteor dibuat secara acak, sehingga pola dan jumlah yang terlihat berubah-ubah.

### UI ingin dibuka lagi setelah Destroy

Destroy menghapus UI sepenuhnya. Jalankan ulang LocalScript untuk membuatnya kembali.

---

## 10. Batasan versi ini

- Ini adalah template/contoh UI, bukan produk toko lengkap.
- Tombol Contoh, toggle, Volume, dropdown, dan Catatan belum dihubungkan dengan fitur gameplay.
- Data TextBox, pilihan dropdown, skala, serta transparansi tidak disimpan lintas sesi.
- Script tidak memakai DataStore, RemoteEvent, server script, atau sistem pembelian.
- Skala 500% dapat melebihi ukuran layar dan skala 10% dapat membuat UI terlalu kecil.
- Efek meteor dan partikel merupakan dekorasi UI; efek tersebut tidak mengubah objek atau lingkungan game.

---

**Nama script:** `NanaoUI_TransparencyTabs_MeteorRefined.lua`  
**Nama ScreenGui:** `NanaoStoreUI`  
**Jenis:** Roblox Luau – UI client-side sample  
**Versi panduan:** 1.0
