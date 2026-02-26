# Feature 1: Gateway Node Connection

## Overview

Connect the Tauri app to OpenClaw Gateway as a **node**. This is the foundation — instead of building a separate WebSocket server, we use the existing OpenClaw Gateway on `localhost:18789`.

## Requirements

### Functional Requirements

1. **Gateway Connection**
   - Connect to `localhost:18789` via WebSocket
   - Perform handshake following OpenClaw Gateway protocol
   - Declare role as `node`

2. **Capability Declaration**
   - Declare caps: `screen`, `camera`, `audio`, `system_state`
   - Declare commands: `screen.capture`, `camera.snap`, `audio.read`, `system.active_window`, `system.clipboard`

3. **Connection Management**
   - Handle connection/disconnection gracefully
   - Reconnect on disconnect (with backoff)
   - Send heartbeats

4. **Error Handling**
   - Invalid handshake
   - Connection refused
   - Auth failures

### Non-Functional Requirements

- Fast startup (< 2 seconds)
- Auto-reconnect on disconnect
- Clean shutdown

## Out of Scope

- Actual screen/camera/audio capture (future features)
- TLS (localhost only)
- Permission requests (skip for now)

## Technical Details

### Port
- Default: `18789` (OpenClaw Gateway)

### Handshake

Follow the Gateway protocol:

```json
// Client → Gateway
{
  "type": "req",
  "id": "...",
  "method": "connect",
  "params": {
    "minProtocol": 3,
    "maxProtocol": 3,
    "client": {
      "id": "vex-sensory",
      "version": "0.1.0",
      "platform": "linux",
      "mode": "node"
    },
    "role": "node",
    "scopes": [],
    "caps": ["screen", "camera", "audio", "system_state"],
    "commands": ["screen.capture", "camera.snap", "audio.read", "system.active_window", "system.clipboard"],
    "permissions": {},
    "locale": "en-US",
    "userAgent": "vex-sensory/0.1.0"
  }
}
```

### Gateway → Client Response

```json
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "type": "hello-ok",
    "protocol": 3,
    "policy": { "tickIntervalMs": 15000 }
  }
}
```

### Protocol Reference

See: https://github.com/openclaw/openclaw/blob/main/docs/gateway/protocol.md

## Implementation Steps

1. Initialize Tauri project
2. Add WebSocket dependency (tokio-tungstenite)
3. Implement Gateway handshake
4. Declare capabilities
5. Handle connection lifecycle
6. Add basic logging
7. Add reconnection logic
8. Write unit tests

## File Structure

```
src/
├── main.rs              # Entry point
├── lib.rs               # Library root
├── gateway/
│   ├── mod.rs           # Gateway module
│   ├── connection.rs    # WebSocket connection
│   ├── handshake.rs     # Connect handshake
│   ├── caps.rs          # Capability declaration
│   └── handler.rs       # Message handler
└── Cargo.toml
```

## Dependencies (Rust)

- `tokio` - Async runtime
- `tokio-tungstenite` - WebSocket
- `serde` - JSON serialization
- `serde_json` - JSON parsing
- `tracing` - Logging
- `tracing-subscriber` - Log output

## Acceptance Criteria

- [ ] Connects to localhost:18789
- [ ] Performs correct handshake
- [ ] Declares node role with caps
- [ ] Receives hello-ok response
- [ ] Handles disconnection gracefully
- [ ] Reconnects on disconnect
- [ ] Logs connection status
- [ ] Clean shutdown on Ctrl+C
- [ ] Reads and understands Gateway Protocol docs

## Notes

This is the foundation. The Tauri app becomes an OpenClaw node, and Vex can invoke its capabilities via the gateway.
