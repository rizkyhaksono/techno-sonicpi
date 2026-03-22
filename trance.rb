# ============================================
# 🌀 TRANCE BEAT — Sonic Pi
# BPM 138 | Key of A minor
# ============================================

use_bpm 138

master_vol = 1.0

# ---- FOUR-ON-THE-FLOOR KICK (tight & punchy) ----
live_loop :kick do
  with_fx :compressor, threshold: 0.25, slope_above: 0.4 do
    sample :bd_haus, amp: 2.5 * master_vol, rate: 0.95, cutoff: 115
    use_synth :sine
    play :a0, attack: 0.001, release: 0.25, amp: 1.5 * master_vol
  end
  sleep 1
end

# ---- OFFBEAT BASS (classic trance rolling bass) ----
live_loop :rolling_bass, sync: :kick do
  use_synth :tb303
  with_fx :distortion, distort: 0.2, mix: 0.25 do
    notes = [:a1, :a1, :c2, :e2, :a1, :a1, :g1, :e1]
    durs =  [0.5,  0.25, 0.25, 0.5, 0.5,  0.25, 0.25, 0.5]
    notes.length.times do |i|
      play notes[i],
        release: durs[i] * 0.75,
        cutoff: rrand(65, 85),
        res: 0.35, wave: 0,
        amp: 1.6 * master_vol
      sleep durs[i]
    end
  end
end

# ---- CLAP ON 2 & 4 ----
live_loop :clap, sync: :kick do
  sleep 1
  sample :sn_dolf, amp: 0.85 * master_vol, rate: 1.05
  sample :perc_snap, amp: 0.4 * master_vol
  sleep 1
end

# ---- OPEN HI-HAT (offbeat) ----
live_loop :hat_open, sync: :kick do
  sleep 0.5
  sample :drum_cymbal_open, amp: 0.3 * master_vol, rate: 1.3, finish: 0.12
  sleep 0.5
end

# ---- CLOSED HI-HAT (16th note shuffle) ----
live_loop :hat_closed, sync: :kick do
  16.times do
    sample :drum_cymbal_closed, amp: rrand(0.15, 0.35) * master_vol, rate: 1.5
    sleep 0.25
  end
end

# ---- RIDE CYMBAL (subtle groove) ----
live_loop :ride, sync: :kick do
  sleep 0.75
  sample :drum_cymbal_pedal, amp: 0.2 * master_vol, rate: 1.6
  sleep 0.25
end

# ---- SUPERSAW PAD (wide trance chords) ----
live_loop :pad, sync: :kick do
  use_synth :supersaw
  with_fx :reverb, room: 0.85, mix: 0.55 do
    with_fx :lpf, cutoff: 95, cutoff_slide: 4 do |f|
      # Am → F → C → G (classic trance progression)
      chords_list = [
        chord(:a3, :minor),
        chord(:f3, :major),
        chord(:c4, :major),
        chord(:g3, :major)
      ]
      chords_list.each do |c|
        play c, attack: 0.8, sustain: 2, release: 1.2,
             cutoff: rrand(80, 100), res: 0.15,
             amp: 0.38 * master_vol, pan: rrand(-0.2, 0.2)
        sleep 4
      end
    end
  end
end

# ---- GATED PAD (sidechain pumping feel) ----
live_loop :gated_pad, sync: :kick do
  use_synth :saw
  with_fx :reverb, room: 0.6, mix: 0.3 do
    with_fx :slicer, phase: 0.25, pulse_width: 0.6, mix: 1 do
      chords_list = [
        chord(:a4, :minor),
        chord(:f4, :major),
        chord(:c5, :major),
        chord(:g4, :major)
      ]
      chords_list.each do |c|
        play c, attack: 0.1, sustain: 3, release: 0.9,
             cutoff: 90, amp: 0.25 * master_vol
        sleep 4
      end
    end
  end
end

# ---- TRANCE ARPEGGIO (signature element) ----
live_loop :arp, sync: :kick do
  use_synth :saw
  with_fx :echo, phase: 0.375, decay: 4, mix: 0.35 do
    with_fx :reverb, room: 0.6, mix: 0.4 do
      with_fx :lpf, cutoff: 100 do
        # Am arpeggio pattern
        arp_am = [:a4, :c5, :e5, :a5, :e5, :c5, :a4, :e4]
        # F major arpeggio
        arp_f  = [:f4, :a4, :c5, :f5, :c5, :a4, :f4, :c4]
        # C major arpeggio
        arp_c  = [:c5, :e5, :g5, :c6, :g5, :e5, :c5, :g4]
        # G major arpeggio
        arp_g  = [:g4, :b4, :d5, :g5, :d5, :b4, :g4, :d4]

        [arp_am, arp_f, arp_c, arp_g].each do |arp_notes|
          # Play pattern twice per chord (8 notes × 0.25 × 2 = 4 beats)
          2.times do
            arp_notes.each do |n|
              play n, attack: 0.01, release: 0.2,
                   cutoff: rrand(85, 105), amp: 0.35 * master_vol
              sleep 0.25
            end
          end
        end
      end
    end
  end
end

# ---- PLUCK MELODY (emotional trance lead) ----
live_loop :lead, sync: :kick do
  use_synth :pluck
  with_fx :reverb, room: 0.75, mix: 0.5 do
    with_fx :echo, phase: 0.75, decay: 5, mix: 0.25 do
      # Wait 16 beats for melody to come in
      sleep 16
      melody = [
        [:a4, 1], [:c5, 0.5], [:e5, 0.5], [:d5, 2],
        [:c5, 1], [:a4, 0.5], [:g4, 0.5], [:a4, 2],
        [:r, 0.5], [:e5, 0.5], [:f5, 1], [:e5, 1],
        [:d5, 0.5], [:c5, 0.5], [:b4, 1], [:a4, 2], [:r, 2]
      ]
      melody.each do |note, dur|
        if note == :r
          sleep dur
        else
          play note, amp: 0.5 * master_vol, release: dur * 0.8, coef: 0.15
          sleep dur
        end
      end
    end
  end
end

# ---- SUPERSAW LEAD (anthem hook, higher octave) ----
live_loop :anthem, sync: :kick do
  use_synth :supersaw
  with_fx :reverb, room: 0.7, mix: 0.45 do
    with_fx :echo, phase: 0.5, decay: 3, mix: 0.2 do
      # Plays every other 16-bar cycle
      sleep 32
      hook = [
        [:e5, 1], [:f5, 0.5], [:e5, 0.5], [:d5, 1], [:c5, 1],
        [:a4, 1], [:c5, 0.5], [:d5, 0.5], [:e5, 2],
        [:f5, 1], [:e5, 0.5], [:d5, 0.5], [:c5, 1], [:b4, 1],
        [:a4, 2], [:r, 2]
      ]
      hook.each do |note, dur|
        if note == :r
          sleep dur
        else
          play note, attack: 0.05, release: dur * 0.85,
               cutoff: 105, amp: 0.35 * master_vol
          # Octave layer
          play note + 12, attack: 0.05, release: dur * 0.85,
               cutoff: 95, amp: 0.15 * master_vol
          sleep dur
        end
      end
    end
  end
end

# ---- ATMOSPHERE / TEXTURE ----
live_loop :atmosphere, sync: :kick do
  use_synth :hollow
  with_fx :reverb, room: 0.95, mix: 0.7 do
    play chord(:a3, :minor7), attack: 6, sustain: 8, release: 6,
         amp: 0.25 * master_vol, cutoff: 75
    sleep 32
  end
end

# ---- CRASH (every 8 bars) ----
live_loop :crash, sync: :kick do
  sample :drum_cymbal_open, amp: 0.65 * master_vol, rate: 0.6,
         attack: 0.01, release: 3
  sleep 16
end

# ---- RISER / WHITE NOISE SWEEP (every 32 bars) ----
live_loop :riser, sync: :kick do
  sleep 24
  use_synth :bnoise
  with_fx :lpf, cutoff: 30, cutoff_slide: 8 do |sweep|
    with_fx :hpf, cutoff: 40 do
      play :a5, attack: 8, release: 0.5, amp: 0.75 * master_vol
      control sweep, cutoff: 130
      sleep 8
    end
  end
end

# ---- SNARE ROLL BUILDUP (before drop) ----
live_loop :snare_roll, sync: :kick do
  sleep 28
  with_fx :reverb, room: 0.5, mix: 0.3 do
    # Accelerating snare roll — 4 beats
    speeds = [0.5, 0.5, 0.25, 0.25, 0.25, 0.25,
              0.125, 0.125, 0.125, 0.125,
              0.125, 0.125, 0.125, 0.125]
    speeds.each do |s|
      sample :sn_dolf, amp: rrand(0.5, 0.9) * master_vol, rate: rrand(0.95, 1.1)
      sleep s
    end
  end
end

# ---- SUB BASS ----
live_loop :sub, sync: :kick do
  use_synth :sine
  play :a0, attack: 0.005, release: 0.5, amp: 1.4 * master_vol
  sleep 1
end