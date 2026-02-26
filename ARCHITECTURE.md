# System Architecture

## Overview
Vex Sensory acts as a sensor node for the Vex AI assistant, bridging environmental data (screen, camera, audio) and system state to the OpenClaw Gateway.

```mermaid
graph TD
    subgraph "Vex Ecosystem"
        Vex[Vex AI / Brain] <-->|Gateway Protocol| GW[OpenClaw Gateway<br/>localhost:18789]
    end

    subgraph "The Body (Tauri App)"
        GN[Gateway Node] <-->|WebSocket| GW
        
        subgraph "Capabilities"
            SC[Screen Capture]
            WC[Webcam Capture]
            AV[Audio / VAD]
            SS[System State]
        end
        
        GN --> SC
        GN --> WC
        GN --> AV
        GN --> SS
        
        UI[React Dashboard] <-->|IPC / Events| GN
    end
```

## Data Flows

### 1. Connection Handshake
1. **Tauri Node** connects to `ws://localhost:18789`.
2. **Node** sends `connect` request with capabilities (`screen`, `camera`, etc.).
3. **Gateway** responds with `hello-ok` and tick interval.

### 2. Command Execution
1. **Vex AI** sends command (e.g., `screen.capture`) to **Gateway**.
2. **Gateway** forwards command to **Tauri Node**.
3. **Tauri Node** executes capture and returns base64 data.
4. **Gateway** returns response to **Vex AI**.

### 3. Event Emission (VAD/Window)
1. **Tauri Node** detects speech or window focus change.
2. **Tauri Node** emits asynchronous `event` to **Gateway**.
3. **Gateway** broadcasts event to connected clients (Vex AI).
