# ============================================
# 🏠 EDM HOUSE BEAT — Sonic Pi
# BPM 126 | Key of E minor
# ============================================

use_bpm 126

# Master volume
master_vol = 1.0

# ---- FOUR-ON-THE-FLOOR KICK ----
live_loop :kick do
  with_fx :compressor, threshold: 0.3, slope_above: 0.5 do
    sample :bd_haus, amp: 2.5 * master_vol, cutoff: 110
    sleep 1
  end
end

# ---- OFFBEAT OPEN HI-HAT (classic house) ----
live_loop :hat_open, sync: :kick do
  sleep 0.5
  sample :drum_cymbal_open, amp: 0.35 * master_vol, rate: 1.2, finish: 0.15
  sleep 0.5
end

# ---- CLOSED HI-HAT SHUFFLE ----
live_loop :hat_closed, sync: :kick do
  8.times do
    sample :drum_cymbal_closed, amp: rrand(0.2, 0.45) * master_vol, rate: 1.3
    sleep 0.25
  end
end

# ---- CLAP / SNARE ON 2 & 4 ----
live_loop :clap, sync: :kick do
  sleep 1
  sample :sn_dolf, amp: 0.9 * master_vol
  sample :perc_snap, amp: 0.5 * master_vol, rate: 0.9
  sleep 1
end

# ---- PERCUSSION RIDES ----
live_loop :perc, sync: :kick do
  sleep 0.75
  sample :elec_tick, amp: 0.3 * master_vol, rate: 1.5
  sleep 0.25
  sample :elec_blip, amp: 0.15 * master_vol, rate: 2.0
  sleep 1
end

# ---- DEEP ROLLING BASSLINE (E minor) ----
live_loop :bass, sync: :kick do
  use_synth :tb303
  notes = [:e1, :e1, :g1, :b1, :e1, :e1, :a1, :g1]
  durations = [0.5, 0.25, 0.25, 0.5, 0.5, 0.25, 0.25, 0.5]
  with_fx :lpf, cutoff: 85 do
    notes.length.times do |i|
      play notes[i],
        release: durations[i] * 0.8,
        cutoff: rrand(60, 90),
        res: 0.3,
        wave: 1,
        amp: 1.8 * master_vol
      sleep durations[i]
    end
  end
end

# ---- CHORD STABS (filtered house chords) ----
live_loop :chords, sync: :kick do
  use_synth :dsaw
  with_fx :lpf, cutoff: 90, res: 0.2 do
    with_fx :reverb, room: 0.6, mix: 0.35 do
      # Em7 → Am7 → C → B7
      chords_seq = [
        chord(:e3, :minor7),
        chord(:a3, :minor7),
        chord(:c4, :major),
        chord(:b3, :dom7)
      ]
      chords_seq.each do |c|
        play c, attack: 0.05, release: 1.5, cutoff: rrand(75, 95),
             amp: 0.4 * master_vol, pan: rrand(-0.2, 0.2)
        sleep 2
      end
    end
  end
end

# ---- SYNTH PLUCK MELODY ----
live_loop :pluck, sync: :kick do
  use_synth :pluck
  with_fx :echo, phase: 0.375, decay: 4, mix: 0.3 do
    with_fx :reverb, room: 0.7, mix: 0.4 do
      melody = [:e4, :r, :b4, :g4, :r, :a4, :b4, :e4,
                :r, :d5, :b4, :r, :g4, :a4, :b4, :r]
      melody.each do |n|
        if n == :r
          sleep 0.25
        else
          play n, amp: 0.45 * master_vol, release: 0.3, coef: 0.2
          sleep 0.25
        end
      end
    end
  end
end

# ---- PAD / ATMOSPHERE ----
live_loop :pad, sync: :kick do
  use_synth :hollow
  with_fx :reverb, room: 0.9, mix: 0.6 do
    with_fx :lpf, cutoff: 80 do
      play chord(:e3, :minor7), attack: 4, sustain: 6, release: 4,
           amp: 0.35 * master_vol
      sleep 16
    end
  end
end

# ---- RISER / SWEEP FX (every 16 bars) ----
live_loop :riser, sync: :kick do
  sleep 56 # Wait 56 beats, then sweep for 8 beats
  use_synth :bnoise
  with_fx :lpf, cutoff: 40, cutoff_slide: 8 do |f|
    play :e4, attack: 8, release: 0, amp: 0.6 * master_vol
    control f, cutoff: 130
    sleep 8
  end
end

# ---- SUB BASS LAYER ----
live_loop :sub, sync: :kick do
  use_synth :sine
  play :e1, attack: 0.01, release: 0.4, amp: 1.2 * master_vol
  sleep 1
end