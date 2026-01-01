# mports

A macOS tool to display open ports with clean output. Inspired by [oports](https://github.com/sdushantha/oports) but built for macOS using `lsof`.

## Installation

```bash
git clone https://github.com/yourusername/mports.git
cd mports
sudo make install
```

To uninstall:
```bash
sudo make uninstall
```

## Usage

```bash
mports              # Show all listening ports
mports port:8080    # Filter by port number
mports proc:node    # Filter by process name
mports pid:1234     # Filter by PID
mports user:nick    # Filter by user
mports proto:tcp    # Filter by protocol (tcp/udp)
mports --all        # Include established connections
```

## Example Output

```
PROTO    PROCESS              PID      USER       LOCAL ADDRESS             STATE
──────── ──────────────────── ──────── ────────── ───────────────────────── ──────────
tcp      node                 12345    nick       *:3000                    LISTEN
tcp6     Python               18228    nick       *:8080                    LISTEN
tcp      Raycast              32274    nick       127.0.0.1:7265            LISTEN
```

## Notes

- Run with `sudo` to see process details for ports owned by other users
- Uses `lsof -i -P -n` under the hood

## License

MIT

