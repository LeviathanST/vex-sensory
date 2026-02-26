# Vex Sensory 🛰️

> [!IMPORTANT]
> Currently, this project is my experimental for Vex (my assistant agent).
> Whole the project are AI-generated.

Vex Sensory is a "Jarvis-like" sensor hub built with **Tauri v2** and **Rust**. It acts as **The Body** for the Vex AI (The Brain), providing real-time digital and environmental senses through the **OpenClaw Gateway**.

## 🚀 Overview

The application captures environmental context and streams it to the Vex assistant:
- **Screen Capture**: Real-time desktop snapshots.
- **Webcam Capture**: Camera frames on demand.
- **Audio / VAD**: Microphone capture with Voice Activity Detection.
- **System State**: Window focus tracking and clipboard integration.

## 🏗️ Architecture

Vex Sensory connects to the **OpenClaw Gateway** (`localhost:18789`) as a specialized node.

```mermaid
graph LR
    subgraph "Vex Ecosystem"
        Vex[Vex AI / Brain] <-->|Gateway Protocol| GW[OpenClaw Gateway]
    end

    subgraph "The Body (Tauri App)"
        GW <-->|WebSocket| GN[Gateway Node]
        GN --> SC[Screen]
        GN --> WC[Webcam]
        GN --> AV[Audio/VAD]
        GN --> SS[System]
    end
```

## 🛠️ Tech Stack

- **Backend**: Tauri v2 (Rust)
- **Frontend**: React (TypeScript)
- **Communication**: OpenClaw Gateway Protocol (WebSocket)
- **Platform**: Linux (Primary)

## 📋 Development Progress

See [PLAN.md](PLAN.md) for the detailed implementation roadmap and feature status.

---

*Project Managers: Levia + Vex*
*Builder: Antigravity*
