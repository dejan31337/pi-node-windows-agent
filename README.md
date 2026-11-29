# Pi Node Windows Agent

A Windows helper for Pi Network Node Monitor / SoloHost.

## Requirements
- Windows 10 or 11
- Python 3.10 or newer
- Docker Desktop
- A working Pi Node Docker container

## Installation
1. Download and extract this release.
2. Double-click install.bat.
3. Enter the same NODE_STATUS_TOKEN configured in SoloHost.
4. Keep your .env file private. Never upload it to GitHub.

## Start
- start.bat: runs with a visible console.
- start-hidden.bat: runs in the background.

## Stop
Double-click stop.bat.

## Configuration
The installer creates a private .env file.
- NODE_STATUS_TOKEN: shared secret used by the monitor and agent.
- AGENT_HOST: listening address; default 0.0.0.0.
- AGENT_PORT: listening port; default 18765.
- PI_NODE_CONTAINER: Docker container name; default testnet2.

The monitor and agent must use the same token.

## Security
- Never publish or share .env or your token.
- /health is public; other endpoints require authentication.
- The agent can inspect node information and logs.
- It can also start, stop, and restart selected node services.
- Do not expose port 18765 directly to the public internet.
- Restrict access with Windows Firewall to trusted local traffic.

## Troubleshooting
- Check that Docker Desktop and your Pi Node container are running.
- Check that the monitor and agent use the same token.
- Check that port 18765 is available.
- Run start.bat to see startup errors.

## License
See the repository license.
