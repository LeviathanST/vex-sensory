# Vex Sensory Development Plan

This plan tracks the implementation of the Vex Sensory Tauri application.

## 01: Gateway Node Connection ⏳
**Goal:** Connect to OpenClaw Gateway as a `node` and declare capabilities.
**Detailed Plan:** [plans/01-gateway-node-connection.md](plans/01-gateway-node-connection.md)

- [ ] Setup `src-tauri` structure & add dependencies (`tokio-tungstenite`, `serde_json`, etc.)
- [ ] Implement `gateway` module for WebSocket handling
- [ ] Implement handshake & capability declaration
- [ ] Add reconnection logic & basic logging
- [ ] Verify connection to `localhost:18789`

## 02: Screen Capture ⏳
**Goal:** Capture screenshots on command.

- [ ] Add `screenshots` and `image` dependencies
- [ ] Implement `screen.capture` command handler
- [ ] Return base64 encoded PNG/JPEG
- [ ] Test with full screen capture

## 03: Webcam Capture ⏳
**Goal:** Capture camera frames on command.

- [ ] Add `nokhwa` dependency
- [ ] Implement `camera.snap` command handler
- [ ] Return base64 encoded JPEG
- [ ] Handle camera detection & disconnection

## 04: Audio / VAD ⏳
**Goal:** Capture microphone audio and emit VAD events.

- [ ] Add `cpal` and `silkv2` dependencies
- [ ] Implement `audio.read` command handler
- [ ] Implement VAD and emit `audio.speech_start/end` events
- [ ] Handle microphone permissions/availability

## 05: System State ⏳
**Goal:** Expose active window and clipboard information.

- [ ] Add `arboard` and `sysinfo` dependencies
- [ ] Implement `system.active_window` and `system.clipboard` handlers
- [ ] Implement system info metadata
- [ ] Emit `system.window_focus_changed` events

---
*Legend: ✅ Done | ⏳ In Progress | ❌ Blocked | 📅 Planned*
