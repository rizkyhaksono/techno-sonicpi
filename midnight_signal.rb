# ============================================
# 🌌 "MIDNIGHT SIGNAL" — Deep Melodic Techno
# BPM 122 | Key of C minor
# Inspired by: Artbat, Tale of Us, Rufus Du Sol
# ============================================

use_bpm 122
use_random_seed 2026

master_vol = 0.9

# ============================================
# 🥁 RHYTHM SECTION
# ============================================

# ---- DEEP KICK (warm, round, not aggressive) ----
live_loop :kick do
  with_fx :compressor, threshold: 0.2, slope_above: 0.35 do
    with_fx :lpf, cutoff: 115 do
      sample :bd_haus, amp: 2.2 * master_vol, rate: 0.9
      use_synth :sine
      play :c1, attack: 0.001, release: 0.3, amp: 1.8 * master_vol
    end
  end
  sleep 1
end

# ---- RIMSHOT GROOVE (swing feel) ----
live_loop :rim, sync: :kick do
  # Pattern with groove & ghost notes
  pattern = [0, 0, 0.6, 0, 0, 0.3, 0, 0.5,
             0, 0, 0.6, 0, 0.2, 0, 0.5, 0.3]
  pattern.each do |vol|
    if vol > 0
      sample :elec_tick, amp: vol * 0.6 * master_vol,
             rate: rrand(1.7, 1.9), pan: rrand(-0.3, 0.3)
    end
    sleep 0.25
  end
end

# ---- CLAP (layered, wide stereo) ----
live_loop :clap, sync: :kick do
  sleep 1
  with_fx :reverb, room: 0.6, mix: 0.35 do
    sample :sn_dolf, amp: 0.7 * master_vol, rate: 1.1
    sample :perc_snap, amp: 0.35 * master_vol, rate: 0.85, pan: -0.2
    sample :perc_snap, amp: 0.35 * master_vol, rate: 0.95, pan: 0.2
  end
  sleep 1
end

# ---- HI-HAT (humanized 16ths, subtle swing) ----
live_loop :hats, sync: :kick do
  16.times do |i|
    accent = (i % 2 == 1) ? 0.38 : 0.18
    accent = accent + rrand(-0.04, 0.07)
    # Skip occasional hit untuk groove lebih hidup
    next if accent < 0.05
    sample :drum_cymbal_closed,
           amp: accent * master_vol,
           rate: rrand(1.25, 1.45),
           pan: rrand(-0.12, 0.12)
    sleep 0.25
  end
end

# ---- OPEN HAT (offbeat, filtered) ----
live_loop :hat_open, sync: :kick do
  sleep 0.5
  sample :drum_cymbal_open, amp: 0.22 * master_vol,
         rate: 1.4, finish: 0.1
  sleep 0.5
end

# ---- SHAKER (texture layer) ----
live_loop :shaker, sync: :kick do
  8.times do
    sample :drum_cymbal_closed, amp: rrand(0.08, 0.18) * master_vol,
           rate: rrand(2.5, 3.5), pan: rrand(-0.4, 0.4)
    sleep 0.5
  end
end

# ---- DEEP TOMS (tribal groove, every 4 bars) ----
live_loop :toms, sync: :kick do
  sleep 12
  with_fx :reverb, room: 0.55, mix: 0.35 do
    with_fx :lpf, cutoff: 90 do
      tom_pattern = [
        [:drum_tom_lo_hard, 0.7, 0.7],
        [:drum_tom_lo_hard, 0.5, 0.8],
        [:drum_tom_mid_hard, 0.5, 0.9],
        [:drum_tom_mid_hard, 0.25, 1.0],
        [:drum_tom_hi_hard, 0.25, 1.1],
        [:drum_tom_lo_hard, 0.5, 0.7],
        [:drum_tom_mid_hard, 0.25, 0.85],
        [:drum_tom_lo_hard, 0.25, 0.75]
      ]
      tom_pattern.each do |samp, dur, rt|
        sample samp, amp: 0.55 * master_vol, rate: rt, pan: rrand(-0.3, 0.3)
        sleep dur
      end
    end
  end
  sleep 1
end

# ============================================
# 🎹 BASS & HARMONY
# ============================================

# ---- DEEP ROLLING BASS (evolving filter) ----
live_loop :bass, sync: :kick do
  use_synth :tb303
  with_fx :lpf, cutoff: 80 do
    with_fx :compressor, threshold: 0.3 do
      # C minor bassline — dark & hypnotic
      phrases = [
        [[:c1, 0.5], [:c2, 0.25], [:c1, 0.25], [:eb1, 0.5], [:g1, 0.25], [:eb1, 0.25]],
        [[:c1, 0.5], [:bb0, 0.25], [:c1, 0.25], [:g1, 0.5], [:f1, 0.25], [:eb1, 0.25]],
        [[:ab0, 0.5], [:ab1, 0.25], [:ab0, 0.25], [:bb0, 0.5], [:c1, 0.25], [:eb1, 0.25]],
        [[:f1, 0.5], [:eb1, 0.25], [:d1, 0.25], [:c1, 0.5], [:g0, 0.25], [:c1, 0.25]]
      ]
      phrases.each do |phrase|
        phrase.each do |note, dur|
          play note,
            release: dur * 0.7,
            cutoff: rrand(55, 80),
            res: rrand(0.2, 0.4),
            wave: 1,
            amp: 1.7 * master_vol
          sleep dur
        end
      end
    end
  end
end

# ---- SUB BASS (pure sine warmth) ----
live_loop :sub, sync: :kick do
  use_synth :sine
  # Follow root notes: C, C, Ab, F
  roots = [:c1, :c1, :ab0, :f0]
  roots.each do |n|
    play n, attack: 0.01, release: 0.55, amp: 1.3 * master_vol
    sleep 1
    play n, attack: 0.01, release: 0.3, amp: 0.8 * master_vol
    sleep 1
    sleep 2
  end
end

# ---- SUPERSAW PAD (wide, lush, slow evolve) ----
live_loop :pad, sync: :kick do
  use_synth :supersaw
  with_fx :reverb, room: 0.9, mix: 0.6 do
    with_fx :lpf, cutoff: 85, cutoff_slide: 8 do |f|
      # Cm → Cm → Ab → Fm
      pads = [
        [chord(:c3, :minor7), 85, 100],
        [chord(:c3, :minor7), 80, 95],
        [chord(:ab3, :major7), 75, 105],
        [chord(:f3, :minor7), 80, 100]
      ]
      pads.each do |ch, cut_start, cut_end|
        control f, cutoff: cut_start
        play ch, attack: 2, sustain: 3, release: 3,
             cutoff: cut_end, res: 0.1,
             amp: 0.32 * master_vol, pan: rrand(-0.15, 0.15)
        sleep 8
      end
    end
  end
end

# ---- DARK CHORD TEXTURE (slow filter sweep, no gating) ----
live_loop :stab, sync: :kick do
  use_synth :prophet
  with_fx :reverb, room: 0.72, mix: 0.4 do
    with_fx :lpf, cutoff: 65, cutoff_slide: 3 do |sweep|
      chords_seq = [
        [chord(:c4, :minor),  75],
        [chord(:eb4, :major), 68],
        [chord(:ab3, :major7), 72],
        [chord(:bb3, :major),  70]
      ]
      chords_seq.each do |ch, cut_target|
        control sweep, cutoff: cut_target
        play ch,
             attack: 0.4,
             sustain: 2.5,
             release: 1.5,
             cutoff: cut_target,
             amp: rrand(0.14, 0.2) * master_vol
        sleep 4
      end
    end
  end
end

# ============================================
# 🎵 MELODIC ELEMENTS
# ============================================

# ---- MOVING CHORD MOTIF (organic, less mechanical) ----
live_loop :arp, sync: :kick do
  use_synth :prophet
  with_fx :echo, phase: 0.75, decay: 10, mix: 0.42 do
    with_fx :reverb, room: 0.82, mix: 0.52 do
      with_fx :lpf, cutoff: 88 do
        # Motif pendek + jeda panjang — biarkan echo yang isi ruang
        motifs = {
          cm:   [[:c4, 0.5], [:g4, 0.5], [:eb4, 1.0], [:r, 1.5], [:bb3, 0.5], [:g4, 1.0], [:r, 3.0]],
          cm2:  [[:eb4, 0.5], [:bb4, 0.5], [:g4, 1.5], [:r, 2.0], [:c4, 0.5], [:eb4, 0.5], [:r, 2.5]],
          ab:   [[:ab3, 0.5], [:eb4, 0.5], [:c4, 1.0], [:r, 2.0], [:g4, 0.75], [:eb4, 0.5], [:r, 2.75]],
          fm:   [[:f3, 0.5], [:c4, 0.5], [:ab3, 1.5], [:r, 1.5], [:eb4, 0.5], [:c4, 0.5], [:r, 3.0]]
        }
        [:cm, :cm2, :ab, :fm].each do |key|
          motifs[key].each do |note, dur|
            if note == :r
              sleep dur
            else
              play note,
                   attack: rrand(0.06, 0.14),
                   release: dur * 1.3,
                   cutoff: rrand(72, 92),
                   amp: rrand(0.16, 0.28) * master_vol
              sleep dur
            end
          end
        end
      end
    end
  end
end

# ---- LEAD MELODY (analog warm, emotional) ----
live_loop :melody, sync: :kick do
  use_synth :prophet
  with_fx :reverb, room: 0.88, mix: 0.58 do
    with_fx :echo, phase: 0.75, decay: 9, mix: 0.28 do
      with_fx :lpf, cutoff: 95 do
        sleep 16 # Enter after buildup
        phrases = [
          # Phrase A — longing
          [[:g4, 1], [:eb5, 1.5], [:d5, 0.5], [:c5, 2], [:r, 1.5],
           [:bb4, 0.5], [:c5, 0.5], [:d5, 1], [:eb5, 1.5], [:d5, 2], [:r, 1]],
          # Phrase B — resolution
          [[:c5, 1], [:eb5, 0.5], [:f5, 0.5], [:g5, 2.5], [:r, 1],
           [:f5, 0.5], [:eb5, 0.5], [:d5, 1], [:c5, 2], [:bb4, 0.5],
           [:c5, 2.5], [:r, 1]]
        ]
        phrases.each do |phrase|
          phrase.each do |note, dur|
            if note == :r
              sleep dur
            else
              play note,
                   attack: rrand(0.2, 0.35),
                   release: dur * 1.1,
                   cutoff: rrand(78, 96),
                   amp: rrand(0.32, 0.46) * master_vol
              sleep dur
            end
          end
        end
      end
    end
  end
end

# ---- ETHEREAL LEAD (high register, ghostly) ----
live_loop :ethereal, sync: :kick do
  use_synth :blade
  with_fx :reverb, room: 0.92, mix: 0.65 do
    with_fx :echo, phase: 1, decay: 8, mix: 0.3 do
      with_fx :lpf, cutoff: 95 do
        sleep 32
        notes = [
          [:g5, 2], [:r, 1], [:eb5, 1], [:f5, 2], [:r, 2],
          [:d5, 1.5], [:eb5, 0.5], [:c5, 3], [:r, 3],
          [:bb4, 1], [:c5, 1], [:eb5, 2], [:g5, 2],
          [:f5, 1.5], [:eb5, 0.5], [:d5, 3], [:r, 3]
        ]
        notes.each do |note, dur|
          if note == :r
            sleep dur
          else
            play note, attack: 0.15, release: dur * 0.9,
                 vibrato_rate: 4, vibrato_depth: 0.06,
                 amp: 0.28 * master_vol
            sleep dur
          end
        end
      end
    end
  end
end

# ============================================
# 🌫️ ATMOSPHERE & FX
# ============================================

# ---- DEEP ATMOSPHERE (evolving drone) ----
live_loop :atmos, sync: :kick do
  use_synth :hollow
  with_fx :reverb, room: 0.97, mix: 0.75 do
    with_fx :lpf, cutoff: 70, cutoff_slide: 16 do |f|
      play chord(:c2, :minor7), attack: 8, sustain: 16, release: 8,
           amp: 0.22 * master_vol
      control f, cutoff: 90
      sleep 32
    end
  end
end

# ---- TEXTURE (granular-like particles) ----
live_loop :texture, sync: :kick do
  with_fx :reverb, room: 0.85, mix: 0.6 do
    8.times do
      sample :ambi_lunar_land, amp: rrand(0.03, 0.1) * master_vol,
             rate: rrand(0.5, 2.0), pan: rrand(-0.7, 0.7),
             start: rrand(0, 0.5), finish: rrand(0.5, 1)
      sleep rrand(0.5, 2)
    end
  end
end

# ---- VINYL CRACKLE (warmth & nostalgia) ----
live_loop :crackle, sync: :kick do
  use_synth :bnoise
  with_fx :hpf, cutoff: 100 do
    with_fx :lpf, cutoff: 115 do
      play :c5, attack: 0.5, sustain: 7, release: 0.5,
           amp: 0.04 * master_vol
      sleep 8
    end
  end
end

# ---- CRASH & TRANSITION FX ----
live_loop :crash, sync: :kick do
  with_fx :reverb, room: 0.8, mix: 0.5 do
    sample :drum_cymbal_open, amp: 0.5 * master_vol,
           rate: 0.55, attack: 0.02, release: 4
  end
  sleep 16
end

# ---- NOISE RISER (32 bar cycle) ----
live_loop :riser, sync: :kick do
  sleep 24
  use_synth :bnoise
  with_fx :lpf, cutoff: 25, cutoff_slide: 8 do |sweep|
    with_fx :hpf, cutoff: 45 do
      with_fx :reverb, room: 0.7, mix: 0.4 do
        play :c5, attack: 8, release: 1, amp: 0.65 * master_vol
        control sweep, cutoff: 130
        sleep 8
      end
    end
  end
end

# ---- DOWNLIFTER (after crash, tension release) ----
live_loop :downlifter, sync: :kick do
  use_synth :bnoise
  with_fx :hpf, cutoff: 120, cutoff_slide: 4 do |dl|
    with_fx :lpf, cutoff: 130 do
      play :c3, attack: 0.01, release: 4, amp: 0.25 * master_vol
      control dl, cutoff: 40
      sleep 4
    end
  end
  sleep 28
end

# ---- IMPACT SUB BOOM (every 16 bars) ----
live_loop :boom, sync: :kick do
  use_synth :sine
  with_fx :reverb, room: 0.6, mix: 0.3 do
    play :c1, attack: 0.001, release: 2.5, amp: 1.0 * master_vol
    play :c0, attack: 0.001, release: 1.5, amp: 0.6 * master_vol
  end
  sleep 32
end