# Audio Instrument Issue: Bagpipe Sound Mapping

## Summary
The audio player (`osmd-audio-player`) consistently falls back to the piano sound instead of using the bagpipe instrument defined in the MusicXML and provided via the SoundFont (`.sf2`).

## Details
- **MIDI Mapping:** MusicXML files typically use MIDI Instrument ID 110 (Bagpipe). The `osmd-audio-player` tries to find a matching instrument but fails, reverting to the default MIDI 0 (Piano).
- **Attempted Fixes:** 
  - Forcing `MidiInstrumentId = 0` in `osmd.Sheet.Instruments`.
  - Forcing `midiId = 0` in `audioPlayer.scoreInstruments`.
  - Upgrading OSMD to 1.9.7 (Improved repetition detection but not instrument mapping).
- **SoundFont Loading:** The `.sf2` file is correctly converted from Base64 to a Blob and applied via `audioPlayer.setSoundFont(url)`, but the mapping between score instruments and SoundFont patches is not taking effect.
- **Note Coloring:** Note coloring (`coloringEnabled: true`) is also not working as expected, which suggests a deeper issue with how `EngravingRules` are being applied to the specific XML files.

## Status
- **Repetitions:** **RESOLVED** (Implementation of a structural hack to unify `Sheet.repetitions` in `index.html`).
- **Instrument Mapping:** **UNRESOLVED** (Falling back to piano).
- **Visual Coloring:** **UNRESOLVED** (Notes remain black).

## Next Steps
1. **Alternative Players:** Investigate alternatives to the unmaintained `osmd-audio-player`.
2. **Official OSMD Player:** Check if the official (paid/sponsor) player solves these mapping issues.
3. **Manual Instrument Injection:** Experiment with manually creating the `instruments` array in the player before loading the score.

---
*Date: 2026-03-16*
*Context: Task 011 cleanup*
