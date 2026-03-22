# Techno Sonic Pi

Koleksi script `Sonic Pi` untuk berbagai genre electronic: psytrance, trance, EDM house drop, hardstyle, melodic techno, dan fusion eksperimental.

## Isi Project

- `acid.rb`: dark psytrance, kick nonstop, acid line agresif.
- `trance.rb`: trance klasik (rolling bass, supersaw pad, uplift vibe).
- `basic_edm.rb`: house/EDM basic groove, cocok untuk fondasi jam.
- `edm_house_drop.rb`: festival EDM house dengan build-drop cepat + background + vocal texture (`:ambi_choir`).
- `hardstyle.rb`: hardstyle dengan distorted kick, reverse bass, dan screech lead.
- `midnight_signal.rb`: deep melodic techno bernuansa atmosferik.
- `malam_seribu.rb`: fusion dangdut x hip-hop x dark (eksperimental).

## Cara Menjalankan

1. Buka aplikasi Sonic Pi.
2. Buka salah satu file `.rb` dari repo ini.
3. Copy isi file ke buffer Sonic Pi.
4. Tekan `Run`.
5. Untuk ganti track, tekan `Stop`, lalu jalankan file lain.

## Saran Workflow

- Mulai dari `basic_edm.rb` untuk cek level audio/speaker.
- Lanjut ke `edm_house_drop.rb` atau `acid.rb` untuk energi drop.
- Gunakan `midnight_signal.rb` untuk vibe warm/deep di intro atau late set.

## Quick Tweak

- Ubah tempo: cari `use_bpm` di file.
- Atur keras/lembut track: ubah `master_vol` (jika ada) atau `amp` per loop.
- Ubah key/chord: edit bagian `set :chords`, `set :root_progression`, atau daftar `notes`.
- Ringankan CPU: kurangi loop FX berat (`reverb`, `echo`, `distortion`) atau turunkan layer pad/texture.

## Catatan

- Semua script menggunakan sample/synth bawaan Sonic Pi.
- Untuk vocal nyata (bukan texture), bisa pakai sample eksternal:

```ruby
sample "/path/ke/vocal.wav", beat_stretch: 4, amp: 1
```