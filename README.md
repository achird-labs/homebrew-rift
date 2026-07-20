# Homebrew Tap for Rift

This is the official Homebrew tap for [Rift](https://github.com/achird-labs/rift), a high-performance, Mountebank-compatible HTTP chaos engineering proxy.

## Installation

```bash
brew tap achird-labs/rift
brew install rift
```

Or install directly:

```bash
brew install achird-labs/rift/rift
```

## Included Binaries

The formula installs:

- `rift` - Main HTTP proxy server (Mountebank-compatible)
- `rift-lint` - Imposter configuration validator
- `rift-tui` - Terminal UI for managing imposters

## Usage

```bash
# Start the server
rift --port 2525

# Validate imposter configurations
rift-lint ./imposters/

# Interactive TUI
rift-tui
```

## Updating

```bash
brew update
brew upgrade rift
```

## More Information

- [Rift Repository](https://github.com/achird-labs/rift)
- [Documentation](https://github.com/achird-labs/rift#readme)
