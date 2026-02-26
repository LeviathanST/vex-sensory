# Feature 4: Audio / VAD

## Overview

Capture audio and implement Voice Activity Detection (VAD) to detect when someone is speaking. Stream audio data to Vex via Gateway.

## Requirements

### Functional Requirements

1. **Audio Capture**
   - Capture microphone audio
   - Support sample rate configuration
   - Mono audio (simpler processing)

2. **Voice Activity Detection**
   - Detect when user is speaking
   - Configurable sensitivity
   - Emit events on speech start/end

3. **Gateway Integration**
   - Respond to `audio.read` command
   - Emit `audio.speech_start` event
   - Emit `audio.speech_end` event

### Non-Functional Requirements

- Low latency audio (< 100ms)
- Efficient VAD processing
- Handle no microphone gracefully

## Out of Scope

- Audio playback (future)
- Multiple microphone arrays
- Audio transcription (future - separate feature)

## Technical Details

### Command Interface

```
Request (Gateway → Node):
{
  "type": "req",
  "id": "...",
  "method": "audio.read",
  "params": {
    "duration_ms": 1000    // optional, default 1000
  }
}

Response (Node → Gateway):
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "data": "base64_encoded_audio...",
    "sample_rate": 16000,
    "channels": 1,
    "format": "pcm",
    "duration_ms": 1000,
    "vad_active": false
  }
}
```

### Events (Node → Gateway)

```
{
  "type": "event",
  "event": "audio.speech_start",
  "payload": {
    "timestamp": 1700000000000
  }
}

{
  "type": "event",
  "event": "audio.speech_end",
  "payload": {
    "duration_ms": 2500,
    "timestamp": 1700000000000
  }
}
```

### Dependencies (Rust)

- `cpal` - Cross-platform audio
- `silkv2` or `webrtc-vad` - Voice activity detection
- `base64` - Encode audio

## Implementation Steps

1. Add audio capture dependency
2. Implement microphone detection
3. Set up audio stream
4. Integrate VAD library
5. Implement Gateway command handler
6. Emit VAD events
7. Handle no microphone gracefully
8. Write tests

## Acceptance Criteria

- [ ] Captures microphone audio
- [ ] Detects speech (VAD)
- [ ] Emits speech_start event
- [ ] Emits speech_end event
- [ ] Responds to audio.read command
- [ ] Handles no microphone gracefully
- [ ] Works on Linux
