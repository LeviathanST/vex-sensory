# Implementation Plan: 01 Gateway Node Connection

**Status:** ⏳ Pending Approval
**Feature Spec:** `docs/features/01-gateway-node.md`

## 1. Objectives
- Establish a robust WebSocket connection to `localhost:18789`.
- Implement the OpenClaw Gateway protocol handshake (v3).
- Declare node capabilities: `screen`, `camera`, `audio`, `system_state`.
- Handle reconnection with exponential backoff and connection heartbeats.

## 2. Technical Stack
- **WebSocket**: `tokio-tungstenite`
- **Serialization**: `serde` / `serde_json`
- **Error Handling**: `thiserror` / `anyhow`
- **Logging**: `tracing` / `tracing-subscriber`

## 3. Implementation Steps

### Phase 1: Dependency & Structure
1. Update `src-tauri/Cargo.toml` with the required crates.
2. Create the internal module structure in `src-tauri/src/gateway/`:
   - `mod.rs`: Public API for the Gateway.
   - `protocol.rs`: Data structures for Gateway messages (Requests/Responses/Events).
   - `connection.rs`: WebSocket client loop and state management.
   - `handshake.rs`: Logic for the `connect` -> `hello-ok` flow.

### Phase 2: Protocol Layer
1. Define `GatewayRequest`, `GatewayResponse`, and `GatewayEvent` structs.
2. Implement JSON serialization/deserialization with `serde`.
3. Hardcode `minProtocol: 3`, `maxProtocol: 3`, and an empty `permissions: {}`.

### Phase 3: Connection & Handshake logic
1. Implement an async `GatewayClient` that connects to the server.
2. Perform the handshake immediately upon connection.
3. Handle the `hello-ok` response to extract `tickIntervalMs`.
4. Implement a heartbeat task to send pings/ticks based on the interval.

### Phase 4: Error Handling & Reconnection
1. Implement a reconnection strategy using exponential backoff.
2. Add graceful shutdown logic to close the connection when the app exits.
3. Add structured logging for all connection state changes.

### Phase 5: Tauri Integration
1. Initialize the Gateway node in `src-tauri/src/lib.rs`.
2. Provide the Gateway state as a Tauri `State` if needed for UI feedback.

## 4. Verification Plan
- **Mock Gateway**: Create a simple test server to verify the handshake flow.
- **Logging**: Check logs for successful connection, heartbeat ticks, and reconnection attempts.
- **Cargo Tasks**:
  - `cargo fmt`: Ensure formatting standards.
  - `cargo clippy`: Verify no technical debt or performance issues.
  - `cargo test`: Run unit tests for protocol serialization.

---
*Created: 2026-02-26*
