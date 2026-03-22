use_debug false
use_bpm 148

set :root_progression, (ring :e1, :f1, :d1, :e1)

live_loop :arranger do
  bar = tick(:bar)
  root = get(:root_progression)[bar % 4]

  section =
    case bar % 32
    when 0..7
      :drop_a
    when 8..15
      :drop_b
    when 16..23
      :tension
    else
      :drop_c
    end

  set :bar_index, bar
  set :root_note, root
  set :section, section
  cue :bar
  sleep 4
end

# Kick always runs to keep constant drop feeling.
live_loop :kick do
  # Sync once, then keep the kick rolling forever with no bar-gap.
  sync :bar if tick(:kick_sync_once) == 0
  with_fx :compressor, pre_amp: 1.3, threshold: 0.25 do
    sample :bd_tek, amp: 3.6, cutoff: 120
    sample :elec_blip2, amp: 0.15, rate: 4
  end
  sleep 1
end

live_loop :rumble do
  sync :bar if tick(:rumble_sync_once) == 0
  with_fx :reverb, room: 0.9, mix: 0.35 do
    with_fx :lpf, cutoff: 90 do
      sample :bd_zum, amp: 0.9, rate: 0.65, attack: 0, release: 0.5
    end
  end
  sleep 1
end

live_loop :bass do
  sync :bar if tick(:bass_sync_once) == 0
  root = get(:root_note) || :e1
  section = get(:section) || :drop_a

  use_synth :tb303
  with_fx :distortion, distort: 0.2, mix: 0.45 do
    # On-beat bass punch to hit together with every kick.
    play root,
      attack: 0.001,
      sustain: 0,
      release: 0.16,
      cutoff: rrand_i(72, 102),
      res: 0.95,
      wave: 0,
      amp: section == :tension ? 1.7 : 2.2
    sleep 1
  end
end

live_loop :hats do
  sync :bar
  section = get(:section) || :drop_a

  8.times do |i|
    sample :drum_cymbal_closed,
      amp: section == :tension ? 0.7 : 0.95,
      finish: 0.12,
      rate: i.even? ? 1.8 : 1.95
    sleep 0.5
  end
end

live_loop :top_perc do
  sync :bar
  section = get(:section) || :drop_a

  if section == :tension
    8.times do
      sample :elec_tick, amp: 0.25, rate: 2.5
      sleep 0.5
    end
  else
    16.times do |i|
      sample :elec_tick, amp: i.even? ? 0.2 : 0.32, rate: 2.2
      sleep 0.25
    end
  end
end

live_loop :acid_riff do
  sync :bar
  root = get(:root_note) || :e1
  root_n = note(root)
  section = get(:section) || :drop_a
  bar = get(:bar_index) || 0

  use_random_seed 7000 + bar
  use_synth :tb303

  with_fx :distortion, distort: 0.35, mix: 0.65 do
    with_fx :echo, phase: 0.25, decay: 2.5, mix: 0.3 do
      16.times do |i|
        n = (ring root_n + 12, root_n + 13, root_n + 15, root_n + 19).choose
        play n,
          attack: 0,
          sustain: 0,
          release: 0.08,
          cutoff: 74 + (Math.sin(i * 0.6) * 16),
          res: 0.97,
          wave: 1,
          amp: section == :drop_c ? 1.2 : 0.95
        sleep 0.25
      end
    end
  end
end

live_loop :dark_drone do
  sync :bar
  root = get(:root_note) || :e1
  root_n = note(root)
  section = get(:section) || :drop_a

  use_synth :prophet
  with_fx :reverb, room: 1, mix: 0.55 do
    play root_n + 24,
      attack: 0.05,
      sustain: 3.5,
      release: 0.5,
      cutoff: section == :tension ? 70 : 82,
      amp: section == :tension ? 0.35 : 0.5
    sleep 4
  end
end

live_loop :transition_fx do
  sync :bar
  bar = get(:bar_index) || 0
  section = get(:section) || :drop_a

  sample :elec_filt_snare, amp: 1.2, rate: 0.85 if bar % 8 == 7
  sample :ambi_haunted_hum, amp: 0.7, rate: 0.5 if section == :tension && bar % 4 == 3

  sleep 4
end