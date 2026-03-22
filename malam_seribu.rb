# ============================================
# 🎭 "MALAM SERIBU" — Dangdut x Hip-Hop x Dark
# BPM 95 | Key: D Phrygian Dominant (Hijaz)
# Scale: D Eb F# G A Bb C#
#
# Fusion: kendang dangdut + 808 trap + dark tension
# ============================================

use_bpm 95
use_random_seed 808

master_vol = 0.85

# ============================================
# 🥁 DRUMS — Dangdut meets Trap
# ============================================

# ---- 808 KICK (pola dangdut) ----
live_loop :kick do
  # 2 bar = 32 step (16th notes)
  # DUT...DUT-DUT.....DUT...DUT....DUT
  pattern = [1,   0, 0, 0,  0, 0, 0, 0.7,  0, 0, 0.85, 0,  0, 0, 0, 0,
             1,   0, 0, 0,  0, 0, 0.75, 0,  0, 0, 0,    0,  0.9, 0, 0, 0]
  pattern.each do |vol|
    if vol > 0
      sample :bd_808, amp: vol * 2.2 * master_vol, rate: rrand(0.73, 0.78)
    end
    sleep 0.25
  end
end

# ---- SNARE/CLAP (beat 2 & 4, layered) ----
live_loop :snare, sync: :kick do
  4.times do
    sleep 1
    with_fx :reverb, room: 0.3, mix: 0.2 do
      sample :sn_dub, amp: rrand(0.82, 0.92) * master_vol,
             rate: rrand(0.93, 0.99)
      sample :drum_snare_soft, amp: 0.3 * master_vol, rate: 1.05
    end
    sleep 1
  end
end

# ---- HI-HATS (trap rolls) ----
live_loop :hats, sync: :kick do
  32.times do |i|
    vol = 0.2
    vol = 0.32 if i % 4 == 2                          # aksen di & beats
    vol = rrand(0.35, 0.52) if [14, 15, 30, 31].include?(i) # trap roll
    sample :drum_cymbal_closed,
           amp: vol * master_vol,
           rate: rrand(1.6, 1.9),
           pan: rrand(-0.12, 0.12)
    sleep 0.25
  end
end

# ---- OPEN HAT (offbeat) ----
live_loop :hat_open, sync: :kick do
  4.times do
    sleep 0.5
    sample :drum_cymbal_open, amp: 0.18 * master_vol,
           rate: 1.5, finish: 0.08
    sleep 1.5
  end
end

# ---- KENDANG (simulasi pakai tom samples) ----
live_loop :kendang, sync: :kick do
  with_fx :lpf, cutoff: 105 do
    with_fx :reverb, room: 0.2, mix: 0.12 do
      # tak = hi tom, tung = lo tom, pak = mid tom
      # Pattern per bar (16 step):
      #   1 e & a | 2 e & a | 3 e & a | 4 e & a
      bar = [
        nil,                                    # 1
        [:drum_tom_hi_hard,  1.35, 0.35],       # e  — tak
        nil,                                    # &
        [:drum_tom_mid_hard, 1.0,  0.2],        # a  — pak (ghost)
        nil,                                    # 2 (snare)
        nil,                                    # e
        [:drum_tom_lo_hard,  0.75, 0.48],       # &  — TUNG
        [:drum_tom_hi_hard,  1.3,  0.28],       # a  — tak
        nil,                                    # 3
        [:drum_tom_hi_hard,  1.4,  0.35],       # e  — tak
        nil,                                    # &
        nil,                                    # a
        nil,                                    # 4 (snare)
        [:drum_tom_mid_hard, 1.1,  0.28],       # e  — pak
        [:drum_tom_lo_hard,  0.8,  0.42],       # &  — TUNG
        [:drum_tom_hi_hard,  1.35, 0.22]        # a  — tak (ghost)
      ]

      # Variasi: bar 2 kendang pattern sedikit beda
      bar2 = [
        nil,
        nil,
        [:drum_tom_hi_hard,  1.38, 0.3],        # & — tak
        nil,
        nil,
        [:drum_tom_hi_hard,  1.3,  0.32],       # e — tak
        nil,
        [:drum_tom_lo_hard,  0.78, 0.5],        # a — TUNG
        nil,
        [:drum_tom_hi_hard,  1.42, 0.3],        # e — tak
        [:drum_tom_mid_hard, 1.05, 0.25],       # & — pak
        nil,
        nil,
        [:drum_tom_lo_hard,  0.72, 0.45],       # e — TUNG
        [:drum_tom_hi_hard,  1.4,  0.3],        # & — tak
        [:drum_tom_hi_hard,  1.45, 0.2]         # a — tak (ghost)
      ]

      [bar, bar2].each do |b|
        b.each do |hit|
          if hit
            samp, rt, amp = hit
            sample samp, amp: amp * master_vol, rate: rt,
                   pan: rrand(-0.2, 0.2)
          end
          sleep 0.25
        end
      end
    end
  end
end

# ============================================
# 🎸 BASS — 808 Sub dengan Slide
# ============================================

live_loop :bass, sync: :kick do
  use_synth :sine
  with_fx :distortion, distort: 0.12, mix: 0.25 do
    # Bar 1: D → octave jump → Eb
    s = play :d1, attack: 0.01, sustain: 1.5, release: 0.2,
             amp: 2.0 * master_vol, note_slide: 0.12
    sleep 1.75
    control s, note: :d2
    sleep 0.75
    play :eb1, attack: 0.01, sustain: 1.0, release: 0.3,
         amp: 1.8 * master_vol
    sleep 1.5

    # Bar 2: D → slide ke G → A → D
    s2 = play :d1, attack: 0.01, sustain: 0.8, release: 0.2,
              amp: 2.0 * master_vol, note_slide: 0.15
    sleep 1.5
    control s2, note: :g1
    sleep 1
    play :a0, attack: 0.01, release: 0.35, amp: 1.6 * master_vol
    sleep 0.5
    play :d1, attack: 0.01, release: 0.45, amp: 1.5 * master_vol
    sleep 1
  end
end

# ============================================
# 🎹 HARMONY & KEYS
# ============================================

# ---- DARK PAD (hollow drone) ----
live_loop :pad, sync: :kick do
  use_synth :hollow
  with_fx :reverb, room: 0.88, mix: 0.6 do
    with_fx :lpf, cutoff: 72, cutoff_slide: 8 do |f|
      # Dm → Ebmaj → Gm → Dm (8 beat / 2 bar each)
      pads = [
        [chord(:d3, :minor),  68, 80],
        [chord(:eb3, :major), 62, 75],
        [chord(:g3, :minor),  65, 78],
        [chord(:d3, :minor),  60, 72]
      ]
      pads.each do |ch, cut_start, cut_end|
        control f, cutoff: cut_start
        play ch, attack: 2, sustain: 4, release: 2,
             cutoff: cut_end, amp: 0.22 * master_vol
        sleep 8
      end
    end
  end
end

# ---- KEYBOARD STABS (dangdut comping) ----
live_loop :keys, sync: :kick do
  use_synth :prophet
  with_fx :reverb, room: 0.35, mix: 0.25 do
    # Stab pattern per 16th note
    [{ch: chord(:d4, :minor),
      vol: [0, 0, 0.3, 0,  0, 0, 0.5, 0.2,  0, 0, 0.3, 0,  0, 0, 0.5, 0]},
     {ch: chord(:eb4, :major),
      vol: [0, 0, 0.3, 0,  0, 0, 0.45, 0.2,  0, 0, 0.3, 0,  0.2, 0, 0.4, 0]}
    ].each do |bar|
      bar[:vol].each do |v|
        if v > 0
          play bar[:ch], attack: 0.02, release: 0.18,
               cutoff: rrand(78, 92), amp: v * 0.4 * master_vol
        end
        sleep 0.25
      end
    end
  end
end

# ============================================
# 🎵 MELODY — Suling (Flute-like)
# ============================================

# ---- SULING MELODY (D Phrygian Dominant / Hijaz) ----
live_loop :suling, sync: :kick do
  use_synth :blade
  with_fx :reverb, room: 0.65, mix: 0.42 do
    with_fx :echo, phase: 0.75, decay: 5, mix: 0.22 do
      phrases = [
        # Phrase A — meliuk naik (4 bars = 16 beats)
        [[:d5,  0.5], [:eb5, 0.25], [:fs5, 0.75], [:g5,  1.5], [:r,   1],
         [:a5,  0.5], [:g5,  0.5],  [:fs5, 1],    [:eb5, 0.5], [:d5,  1],  [:r, 0.5],
         [:a4,  0.5], [:bb4, 0.25], [:a4,  0.75], [:g4,  1.5], [:r,   1],
         [:fs4, 0.5], [:g4,  0.5],  [:a4,  0.5],  [:d5,  1.5], [:r,   1]],

        # Phrase B — jawaban turun (4 bars = 16 beats)
        [[:a5,  0.5], [:bb5, 0.25], [:a5,  0.75], [:g5,  1.5], [:r,   1],
         [:fs5, 0.5], [:g5,  0.5],  [:a5,  0.5],  [:fs5, 1.5], [:r,   1],
         [:eb5, 0.5], [:d5,  0.5],  [:cs5, 1],    [:d5,  1],   [:r,   1],
         [:a4,  0.5], [:d5,  0.5],  [:eb5, 0.5],  [:d5,  1.5], [:r,   1]]
      ]

      phrases.each do |phrase|
        phrase.each do |note, dur|
          if note == :r
            sleep dur
          else
            play note,
                 attack: 0.06,
                 release: dur * 0.85,
                 vibrato_rate: rrand(4.5, 6.5),
                 vibrato_depth: 0.08,
                 amp: rrand(0.26, 0.38) * master_vol
            sleep dur
          end
        end
      end
    end
  end
end

# ---- SULING ORNAMENT (grace notes, sparse) ----
live_loop :suling_grace, sync: :kick do
  with_fx :reverb, room: 0.5, mix: 0.35 do
    use_synth :blade
    sleep 4
    # grace note ornaments sesekali
    ornaments = [
      [[:fs5, 0.08], [:g5, 0.5]],
      [[:eb5, 0.08], [:d5, 0.5]],
      [[:a4,  0.08], [:bb4, 0.5]],
      [[:cs5, 0.08], [:d5, 0.5]]
    ]
    ornaments.each do |orn|
      orn.each do |note, dur|
        play note, attack: 0.01, release: dur * 0.6,
             vibrato_rate: 6, vibrato_depth: 0.1,
             amp: rrand(0.15, 0.25) * master_vol
        sleep dur
      end
      sleep rrand(3, 6)
    end
  end
end

# ============================================
# 🌫️ ATMOSPHERE — Dark Tension
# ============================================

# ---- DARK DRONE ----
live_loop :drone, sync: :kick do
  use_synth :hollow
  with_fx :reverb, room: 0.96, mix: 0.72 do
    with_fx :lpf, cutoff: 58, cutoff_slide: 16 do |f|
      play chord(:d2, :minor7), attack: 10, sustain: 14, release: 8,
           amp: 0.18 * master_vol
      control f, cutoff: 78
      sleep 32
    end
  end
end

# ---- NOISE TEXTURE (gelap, bergerak) ----
live_loop :dark_texture, sync: :kick do
  with_fx :reverb, room: 0.82, mix: 0.55 do
    samps = [:ambi_dark_woosh, :ambi_haunted_hum, :ambi_lunar_land]
    8.times do
      sample samps.choose,
             amp: rrand(0.03, 0.08) * master_vol,
             rate: rrand(0.3, 0.9),
             pan: rrand(-0.6, 0.6)
      sleep rrand(1.5, 5)
    end
  end
end

# ---- VINYL CRACKLE ----
live_loop :crackle, sync: :kick do
  use_synth :bnoise
  with_fx :hpf, cutoff: 100 do
    with_fx :lpf, cutoff: 118 do
      play :c5, attack: 0.3, sustain: 7, release: 0.5,
           amp: 0.035 * master_vol
      sleep 8
    end
  end
end

# ---- TENSION RISER (setiap 32 bar) ----
live_loop :riser, sync: :kick do
  sleep 24
  use_synth :bnoise
  with_fx :lpf, cutoff: 20, cutoff_slide: 8 do |sweep|
    with_fx :hpf, cutoff: 40 do
      with_fx :reverb, room: 0.6, mix: 0.35 do
        play :d5, attack: 8, release: 1, amp: 0.5 * master_vol
        control sweep, cutoff: 125
        sleep 8
      end
    end
  end
end

# ---- SUB IMPACT (periodic boom) ----
live_loop :boom, sync: :kick do
  use_synth :sine
  with_fx :reverb, room: 0.5, mix: 0.25 do
    play :d1, attack: 0.001, release: 2.5, amp: 0.85 * master_vol
    play :d0, attack: 0.001, release: 1.5, amp: 0.5 * master_vol
  end
  sleep 32
end
