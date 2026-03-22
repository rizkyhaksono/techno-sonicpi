# Festival EDM House drop (inspired vibe)

use_debug false
use_bpm 126

set :chords, (ring chord(:e3, :minor7), chord(:c3, :major7), chord(:g3, :major), chord(:d3, :major))

live_loop :arranger do
  bar = tick(:bar)
  prog = get(:chords)
  set :bar_index, bar
  set :bar_chord, prog[bar % 4]
  set :root_note, note(prog[bar % 4][0]) - 24

  section =
    case bar % 32
    when 0..3
      :intro
    when 4..11
      :build
    when 12..23
      :drop
    when 24..27
      :break
    else
      :drop2
    end

  set :section, section
  cue :bar
  sleep 4
end

live_loop :background_atmo do
  sync :bar
  section = get(:section) || :intro

  with_fx :reverb, room: 0.95, mix: 0.6 do
    with_fx :lpf, cutoff: 90 do
      amp = [:drop, :drop2].include?(section) ? 0.18 : 0.28
      sample :ambi_dark_woosh, amp: amp, rate: 0.45
    end
  end
  sleep 4
end

live_loop :vocal_texture do
  sync :bar
  section = get(:section) || :intro
  bar = get(:bar_index) || 0

  # Built-in choir sample for vocal-like texture.
  if [:build, :break, :drop2].include?(section)
    with_fx :reverb, room: 1, mix: 0.7 do
      sample :ambi_choir, amp: section == :build ? 0.35 : 0.5, rate: 0.8
    end
  end

  # Small chop at the end of every 8 bars to create vocal punctuation.
  if bar % 8 == 7
    sample :ambi_choir, amp: 0.3, start: 0.1, finish: 0.2, rate: 1.3
    sleep 0.5
    sample :ambi_choir, amp: 0.3, start: 0.2, finish: 0.28, rate: 1.45
    sleep 3.5
  else
    sleep 4
  end
end

live_loop :kick do
  sync :bar if tick(:kick_sync_once) == 0
  section = get(:section) || :intro
  amp = (section == :build ? 2.7 : 3.2)

  sample :bd_tek, amp: amp, cutoff: 120
  sleep 1
end

live_loop :clap_snare do
  sync :bar if tick(:clap_sync_once) == 0
  section = get(:section) || :intro

  if [:drop, :drop2].include?(section)
    sleep 1
    sample :sn_dolf, amp: 1.3
    sleep 1
    sleep 1
    sample :sn_dolf, amp: 1.3
    sleep 1
  elsif section == :build
    sleep 2
    sample :sn_zome, amp: 0.8
    sleep 2
  else
    sleep 4
  end
end

live_loop :snare_roll do
  sync :bar
  section = get(:section) || :intro
  bar = get(:bar_index) || 0
  next sleep(4) unless section == :build

  if bar % 8 == 7
    16.times do
      sample :elec_filt_snare, amp: 0.75, rate: 1.25
      sleep 0.25
    end
  else
    8.times do
      sample :elec_filt_snare, amp: 0.5, rate: 1.05
      sleep 0.5
    end
  end
end

live_loop :offbeat_bass do
  sync :bar if tick(:bass_sync_once) == 0
  section = get(:section) || :intro
  root = get(:root_note) || note(:e1)

  if [:drop, :drop2].include?(section)
    use_synth :fm
    sleep 0.5
    play root, release: 0.24, attack: 0.01, depth: 2.2, divisor: 1, amp: 1.95
    sleep 0.5
  elsif section == :build
    use_synth :fm
    sleep 0.5
    play root, release: 0.14, attack: 0.01, depth: 1.5, divisor: 2, amp: 0.9
    sleep 0.5
  else
    sleep 1
  end
end

live_loop :chord_stab do
  sync :bar
  section = get(:section) || :intro
  ch = get(:bar_chord) || chord(:e3, :minor7)

  if [:drop, :drop2].include?(section)
    use_synth :supersaw
    with_fx :reverb, room: 0.8, mix: 0.32 do
      with_fx :slicer, phase: 0.25, mix: 0.25 do
        4.times do
          play ch, attack: 0.01, sustain: 0.18, release: 0.2, cutoff: 108, amp: 0.95
          sleep 1
        end
      end
    end
  elsif section == :build
    use_synth :prophet
    with_fx :reverb, room: 0.9, mix: 0.5 do
      play ch, attack: 0.5, sustain: 3.0, release: 0.5, cutoff: 85, amp: 0.8
      sleep 4
    end
  else
    sleep 4
  end
end

live_loop :lead_hook do
  sync :bar
  section = get(:section) || :intro
  root = (get(:root_note) || note(:e1)) + 24
  next sleep(4) unless [:drop, :drop2].include?(section)

  use_synth :dsaw
  with_fx :reverb, room: 0.8, mix: 0.35 do
    with_fx :echo, phase: 0.25, mix: 0.25, decay: 2.5 do
      # Anthemic 8-note motif for festival-style drop hooks.
      pattern = (ring root + 7, root + 10, root + 12, root + 15, root + 12, root + 10, root + 7, root + 5)
      8.times do |i|
        play pattern[i], release: 0.16, attack: 0.003, cutoff: 112, amp: 1.05
        sleep 0.5
      end
    end
  end
end

live_loop :build_noise do
  sync :bar
  section = get(:section) || :intro
  bar = get(:bar_index) || 0
  next sleep(4) unless section == :build

  with_fx :hpf, cutoff: 95 do
    sample :elec_cymbal, amp: 0.25 + ((bar % 8) * 0.08), rate: 1.2
  end
  sleep 4
end

live_loop :hats do
  sync :bar if tick(:hats_sync_once) == 0
  section = get(:section) || :intro

  if [:drop, :drop2].include?(section)
    sample :drum_cymbal_closed, amp: 0.75, finish: 0.1, rate: 1.8
    sleep 0.5
    sample :drum_cymbal_pedal, amp: 0.45, rate: 1.5
    sleep 0.5
  elsif section == :build
    sample :drum_cymbal_closed, amp: 0.45, finish: 0.08, rate: 1.7
    sleep 0.5
    sleep 0.5
  else
    sleep 1
  end
end

live_loop :fx do
  sync :bar
  section = get(:section) || :intro
  bar = get(:bar_index) || 0

  sample :ambi_glass_hum, amp: 0.45, rate: 0.7 if section == :break
  sample :elec_up_ramp, amp: 1.0, rate: 0.85 if section == :build && bar % 8 == 6
  sample :elec_filt_snare, amp: 1.2, rate: 0.9 if bar % 8 == 7
  sample :misc_cineboom, amp: 0.8 if [11, 23, 31].include?(bar % 32)

  sleep 4
end
