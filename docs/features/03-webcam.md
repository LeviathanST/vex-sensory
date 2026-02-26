# Feature 3: Webcam Capture

## Overview

Capture webcam frames and stream them to Vex via the OpenClaw Gateway.

## Requirements

### Functional Requirements

1. **Webcam Capture**
   - Detect available cameras
   - Capture single frames
   - Support multiple cameras (selectable)

2. **Gateway Integration**
   - Respond to `camera.snap` command
   - Return image data (base64)
   - Support resolution selection

3. **Configuration**
   - Resolution: 480p, 720p, 1080p
   - Format: JPEG (for efficiency)

### Non-Functional Requirements

- Fast capture (< 200ms)
- Handle camera disconnection
- Graceful fallback if no camera

## Out of Scope

- Video streaming (future)
- Camera controls (brightness, etc.)
- Multiple simultaneous streams

## Technical Details

### Command Interface

```
Request (Gateway → Node):
{
  "type": "req",
  "id": "...",
  "method": "camera.snap",
  "params": {
    "device": "/dev/video0",  // optional, default first
    "resolution": "720p"      // 480p, 720p, 1080p
  }
}

Response (Node → Gateway):
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "data": "base64_encoded_image...",
    "width": 1280,
    "height": 720,
    "format": "jpeg",
    "device": "/dev/video0",
    "timestamp": 1700000000000
  }
}
```

### Dependencies (Rust)

- `nokhwa` - Cross-platform camera capture
- `image` - Image processing
- `base64` - Encode images

## Implementation Steps

1. Add webcam capture dependency
2. Implement camera detection
3. Implement frame capture
4. Handle Gateway command
5. Return base64 image
6. Handle camera disconnection
7. Write tests

## Acceptance Criteria

- [ ] Detects available cameras
- [ ] Captures frame on command
- [ ] Returns base64 image data
- [ ] Handles missing camera gracefully
- [ ] Works on Linux
