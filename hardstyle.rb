# ============================================
# ⚡ HARDSTYLE BEAT — Sonic Pi
# BPM 150 | Key of D minor
# ============================================

use_bpm 150

master_vol = 1.0

# ---- HARDSTYLE DISTORTED KICK ----
# Layered kick: punchy top + distorted tail
live_loop :kick do
  with_fx :distortion, distort: 0.7, mix: 0.6 do
    with_fx :compressor, threshold: 0.2, slope_above: 0.3 do
      sample :bd_haus, amp: 3.0 * master_vol, rate: 0.85, cutoff: 130
      # Kick tail — pitched sine thump
      use_synth :sine
      play :d1, attack: 0.001, release: 0.35, amp: 2.5 * master_vol
    end
  end
  sleep 1
end

# ---- REVERSE BASS (signature hardstyle element) ----
live_loop :reverse_bass, sync: :kick do
  use_synth :dsaw
  with_fx :distortion, distort: 0.5, mix: 0.5 do
    with_fx :lpf, cutoff: 75 do
      # Reverse bass plays on the offbeat
      sleep 0.5
      play :d1, attack: 0.3, release: 0.15, cutoff: 70,
           amp: 2.2 * master_vol, res: 0.4
      sleep 0.5
    end
  end
end

# ---- HARD SNARE / CLAP ON 2 & 4 ----
live_loop :snare, sync: :kick do
  sleep 1
  with_fx :distortion, distort: 0.3, mix: 0.3 do
    sample :sn_dolf, amp: 1.2 * master_vol, rate: 0.9
    sample :perc_snap, amp: 0.7 * master_vol, rate: 0.8
    sample :drum_snare_hard, amp: 0.9 * master_vol, rate: 1.1
  end
  sleep 1
end

# ---- HI-HATS (driving pattern) ----
live_loop :hats, sync: :kick do
  # Pattern: x.x. x.xx x.x. x.xx (x=hit, .=rest)
  pattern = [1, 0, 1, 0, 1, 0, 1, 1, 1, 0, 1, 0, 1, 0, 1, 1]
  accents = [0.6, 0, 0.3, 0, 0.5, 0, 0.3, 0.4, 0.6, 0, 0.3, 0, 0.5, 0, 0.3, 0.4]
  16.times do |i|
    if pattern[i] == 1
      sample :drum_cymbal_closed, amp: accents[i] * master_vol, rate: 1.4
    end
    sleep 0.25
  end
end

# ---- HARDSTYLE SCREECH LEAD ----
live_loop :screech, sync: :kick do
  use_synth :supersaw
  with_fx :distortion, distort: 0.6, mix: 0.55 do
    with_fx :reverb, room: 0.4, mix: 0.25 do
      with_fx :hpf, cutoff: 85 do
        # Aggressive screech melody in D minor
        melody = [
          [:d5, 0.5], [:f5, 0.5], [:a5, 0.25], [:g5, 0.25], [:f5, 0.5],
          [:e5, 0.25], [:d5, 0.25], [:a4, 0.5], [:r, 0.5],
          [:d5, 0.5], [:f5, 0.5], [:g5, 0.5], [:a5, 0.25], [:g5, 0.25],
          [:f5, 0.5], [:e5, 0.25], [:f5, 0.25], [:d5, 0.5], [:r, 0.5]
        ]
        melody.each do |note, dur|
          if note == :r
            sleep dur
          else
            play note, attack: 0.02, release: dur * 0.7,
                 cutoff: rrand(95, 120), res: 0.5,
                 amp: 0.55 * master_vol, pan: rrand(-0.15, 0.15)
            sleep dur
          end
        end
      end
    end
  end
end

# ---- EUPHORIC LEAD (octave higher, softer) ----
live_loop :euphoric, sync: :kick do
  use_synth :saw
  with_fx :reverb, room: 0.7, mix: 0.5 do
    with_fx :echo, phase: 0.5, decay: 3, mix: 0.2 do
      # Plays every other 8-bar phrase
      sleep 16
      notes = [
        [:d5, 1], [:f5, 1], [:a5, 2],
        [:g5, 1], [:f5, 1], [:e5, 1], [:d5, 1],
        [:d5, 1], [:f5, 1], [:g5, 2],
        [:a5, 1], [:g5, 0.5], [:f5, 0.5], [:e5, 1], [:d5, 1]
      ]
      notes.each do |note, dur|
        play note, attack: 0.05, release: dur * 0.85,
             cutoff: 105, amp: 0.4 * master_vol
        play note + 12, attack: 0.05, release: dur * 0.85,
             cutoff: 100, amp: 0.2 * master_vol
        sleep dur
      end
    end
  end
end

# ---- POWER CHORDS (staccato stabs) ----
live_loop :stabs, sync: :kick do
  use_synth :dsaw
  with_fx :distortion, distort: 0.35, mix: 0.3 do
    with_fx :reverb, room: 0.3, mix: 0.2 do
      # Dm → Bb → C → Dm
      progression = [
        [chord(:d4, :minor), 2],
        [chord(:bb3, :major), 2],
        [chord(:c4, :major), 2],
        [chord(:d4, :minor), 1],
        [nil, 1]
      ]
      progression.each do |ch, dur|
        if ch
          play ch, attack: 0.01, release: 0.15, cutoff: 95,
               amp: 0.5 * master_vol
        end
        sleep dur
      end
    end
  end
end

# ---- SUB BASS REINFORCEMENT ----
live_loop :sub, sync: :kick do
  use_synth :sine
  with_fx :compressor, threshold: 0.3 do
    play :d1, attack: 0.005, release: 0.5, amp: 1.8 * master_vol
    sleep 1
  end
end

# ---- CRASH ACCENT (every 8 bars) ----
live_loop :crash, sync: :kick do
  sample :drum_cymbal_open, amp: 0.7 * master_vol, rate: 0.7,
         attack: 0.01, release: 2
  sleep 16
end

# ---- RISER / BUILDUP (noise sweep every 32 bars) ----
live_loop :riser, sync: :kick do
  sleep 24
  # 8-beat noise riser
  use_synth :bnoise
  with_fx :lpf, cutoff: 30, cutoff_slide: 8 do |sweep|
    with_fx :hpf, cutoff: 50 do
      s = play :d5, attack: 8, release: 0, amp: 0.8 * master_vol
      control sweep, cutoff: 130
      sleep 7.5
    end
  end
  # Impact moment — silence then drop
  sample :drum_cymbal_open, amp: 1.5 * master_vol, rate: 0.5
  sleep 0.5
end

# ---- KICK ROLL for DROPS (rapid-fire kicks) ----
live_loop :kickroll, sync: :kick do
  sleep 28  # Wait 28 beats, then 4-beat roll before drop
  with_fx :distortion, distort: 0.5, mix: 0.4 do
    # Accelerating kick roll
    [0.5, 0.5, 0.25, 0.25, 0.25, 0.25,
     0.125, 0.125, 0.125, 0.125, 0.125, 0.125, 0.125, 0.125].each do |s|
      sample :bd_haus, amp: 2.0 * master_vol, rate: 0.9, cutoff: 120
      sleep s
    end
  end
end

# ---- ANTI-CLIMAX PERCUSSION (tom hits) ----
live_loop :toms, sync: :kick do
  sleep 4
  with_fx :reverb, room: 0.5, mix: 0.3 do
    sample :drum_tom_lo_hard, amp: 0.5 * master_vol, rate: 0.8
    sleep 2
    sample :drum_tom_mid_hard, amp: 0.45 * master_vol, rate: 0.9
    sleep 2
  end
end