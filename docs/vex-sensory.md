# Vex Sensory

A "Jarvis-like" system that provides real-time digital and environmental senses to the Vex AI assistant.

## Vision

Vex (the AI) acts as the **Architect/Strategist**, while Antigravity acts as the **Builder/Coder**. This project gives Vex eyes, ears, and awareness of the computer's state.

## System Architecture

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   The Body      │     │   OpenClaw      │     │   The Brain     │
│  (Tauri App)    │────▶│   Gateway       │◀────│  (Vex/OpenClaw) │
│                 │     │  localhost:18789 │     │                 │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

- **The Body**: Tauri app capturing screen, webcam, audio, system state
- **OpenClaw Gateway**: The communication hub (not a custom server!)
- **The Brain**: Vex AI pulling context via gateway

## Tech Stack

- **Backend**: Tauri (Rust)
- **Frontend**: TypeScript/JavaScript
- **Communication**: OpenClaw Gateway Protocol (WebSocket)
- **Platform**: Linux (primary), cross-platform later

## Gateway Integration

The Tauri app connects to OpenClaw Gateway as a **node** with capabilities:
- Screen capture
- Webcam
- Audio/VAD
- System state (active windows, clipboard)

**Protocol docs**: https://github.com/openclaw/openclaw/blob/main/docs/gateway/protocol.md

## Features

- [ ] Gateway Node Connection
- [ ] Screen Capture
- [ ] Webcam Capture
- [ ] Audio / VAD
- [ ] System State (active windows, clipboard)
- [ ] Capability Declaration

## Communication Protocol

See OpenClaw Gateway Protocol docs above. This is NOT a custom protocol — we use what OpenClaw already provides.

## Current Status

This project is in the planning phase. Features are being specified one by one.

---

*Project Managers: Levia + Vex*
*Builder: Antigravity*
