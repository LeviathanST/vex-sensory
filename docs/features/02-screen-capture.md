# Feature 2: Screen Capture

## Overview

Capture screenshots and stream them to Vex via the OpenClaw Gateway. The Tauri app acts as a node with screen capture capability.

## Requirements

### Functional Requirements

1. **Screen Capture**
   - Capture full screen or specific region
   - Support multiple monitors (future)
   - Configurable quality/format

2. **Gateway Integration**
   - Respond to `screen.capture` command from Gateway
   - Return image data (base64 or file path)
   - Support both snapshot and streaming modes

3. **Configuration**
   - Capture format: PNG, JPEG
   - Quality settings
   - FPS for streaming (if supported)

### Non-Functional Requirements

- Low latency capture (< 500ms)
- Efficient memory usage
- Handle capture failures gracefully

## Out of Scope

- Multiple monitor support (future)
- GPU-accelerated capture (future)
- Screen recording (future - use separate feature)

## Technical Details

### Command Interface

```
Request (Gateway → Node):
{
  "type": "req",
  "id": "...",
  "method": "screen.capture",
  "params": {
    "format": "png",       // or "jpeg"
    "quality": 80,         // 0-100 for jpeg
    "region": {            // optional, full screen if omitted
      "x": 0,
      "y": 0,
      "width": 1920,
      "height": 1080
    }
  }
}

Response (Node → Gateway):
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "data": "base64_encoded_image...",
    "width": 1920,
    "height": 1080,
    "format": "png",
    "timestamp": 1700000000000
  }
}
```

### Dependencies (Rust)

- `xcap` or `screenshots` - Screen capture
- `image` - Image processing
- `base64` - Encode images

## Implementation Steps

1. Add screen capture dependency to Cargo.toml
2. Implement capture function
3. Handle Gateway command
4. Return base64 encoded image
5. Add error handling
6. Write tests

## Acceptance Criteria

- [ ] Captures screenshot on command
- [ ] Returns base64 image data
- [ ] Supports PNG format
- [ ] Handles capture errors gracefully
- [ ] Works on Linux (primary)
