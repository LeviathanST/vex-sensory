# Feature 5: System State

## Overview

Capture system state information: active window, clipboard content, and system metadata. Expose via Gateway commands.

## Requirements

### Functional Requirements

1. **Active Window**
   - Get title of currently focused window
   - Get window application name
   - Track window focus changes

2. **Clipboard**
   - Read clipboard text content
   - (Optional) Write clipboard (future)

3. **System Info**
   - OS name and version
   - Username
   - Hostname

4. **Gateway Integration**
   - Respond to `system.active_window` command
   - Respond to `system.clipboard` command
   - Emit `system.window_focus_changed` event

### Non-Functional Requirements

- Fast response (< 50ms)
- Handle missing permissions gracefully
- Track changes efficiently

## Out of Scope

- Window screenshots (use screen capture)
- Clipboard images/files (future)
- Process list (future)

## Technical Details

### Commands

```
// Get active window
Request:
{
  "type": "req",
  "id": "...",
  "method": "system.active_window",
  "params": {}
}

Response:
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "title": "Visual Studio Code",
    "app": "code",
    "pid": 12345,
    "timestamp": 1700000000000
  }
}

// Get clipboard
Request:
{
  "type": "req",
  "id": "...",
  "method": "system.clipboard",
  "params": {}
}

Response:
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "content": "text from clipboard",
    "timestamp": 1700000000000
  }
}

// Get system info
Request:
{
  "type": "req",
  "id": "...",
  "method": "system.info",
  "params": {}
}

Response:
{
  "type": "res",
  "id": "...",
  "ok": true,
  "payload": {
    "os": "Linux",
    "os_version": "6.1.0",
    "hostname": "levia-laptop",
    "username": "levia"
  }
}
```

### Events

```
// Window focus changed
{
  "type": "event",
  "event": "system.window_focus_changed",
  "payload": {
    "title": "Firefox",
    "app": "firefox",
    "timestamp": 1700000000000
  }
}
```

### Dependencies (Rust)

- `xdotool` or `x11` - Active window (Linux)
- `arboard` - Cross-platform clipboard
- `sysinfo` - System information

## Implementation Steps

1. Add dependencies
2. Implement active window detection (Linux)
3. Implement clipboard read
4. Implement system info
5. Handle Gateway commands
6. (Optional) Emit window focus events
7. Write tests

## Acceptance Criteria

- [ ] Returns active window title
- [ ] Returns active window app name
- [ ] Reads clipboard text
- [ ] Returns system info (OS, hostname, username)
- [ ] Handles missing permissions gracefully
- [ ] Works on Linux
