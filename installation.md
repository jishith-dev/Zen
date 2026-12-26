## Installation

Zen provides automated installers for Linux, macOS, Termux and Windows. The installers download the selected Zen version, configure the required toolchain and update PATH when needed.

### Quick Installation

#### Linux, macOS and Termux

Open a terminal and run:

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y
```

This installs the latest available stable release.

#### Windows (PowerShell)

Open PowerShell and run:

```powershell
irm https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1 | iex
```

The Windows installer automatically configures missing dependencies:

- Git is installed using `winget`.
- Node.js and the MSYS2 toolchain are installed under `~\.zen-toolchain`.
- LLVM, libcurl and OpenSSL dependencies are configured.
- No administrator privileges are required for the Zen toolchain installation.

Open a new terminal after installation so the updated PATH takes effect.

> **PowerShell compatibility:** `irm` and `iex` are PowerShell aliases. This command is intended for Windows PowerShell 5.1 and PowerShell 7+. It does not work directly in CMD. It may also fail if GitHub is inaccessible or PowerShell cannot download the installer.

#### Windows (CMD)

CMD does not support PowerShell commands directly. Use:

```bat
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest 'https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1' -OutFile \"$env:TEMP\zen-install.ps1\"; & \"$env:TEMP\zen-install.ps1\""
```

Alternatively, open PowerShell and follow the PowerShell installation instructions.

### Alternative Installation Methods

#### 1. Install a Specific Version

You can install a specific release using its Git tag.

**Linux, macOS and Termux:**

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y --tag v4.0.0-rc.1
```

**Windows (PowerShell):**

First, download the installer into a script block:

```powershell
$zen = [scriptblock]::Create((irm https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1))
```

Then execute it with the desired version:

```powershell
& $zen -Tag v4.0.0-rc.1
```

#### 2. Install from a Branch

Install the latest commit from a Git branch instead of a release tag.

This method is unpinned and does not perform a VERSION check.

**Linux, macOS and Termux:**

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y --branch main
```

**Windows (PowerShell):**

```powershell
& $zen -Branch main
```

#### 3. Custom Installation Location

By default, Zen is installed under `~/.zen`, with the executable placed in the appropriate `bin` directory.

You can change the installation prefix.

**Linux, macOS and Termux:**

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y --prefix /usr/local
```

The selected directory must be writable by the current user.

**Windows (PowerShell):**

```powershell
& $zen -Prefix C:\Tools\Zen
```

#### 4. Interactive Installation

On Linux, macOS and Termux, you can run the installer without `-y` to enable interactive prompts.

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash
```

The installer asks before installing dependencies or modifying shell configuration files.

> The PowerShell installer always runs non-interactively.

#### 5. Reinstall Zen

Use `--force` or `-Force` to reinstall even when the same version or branch is already installed.

**Linux, macOS and Termux:**

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y --force
```

**Windows (PowerShell):**

```powershell
& $zen -Force
```

#### 6. Skip PATH Configuration

Prevent the installer from modifying shell configuration files or the Windows user PATH.

**Linux, macOS and Termux:**

```bash
curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y --no-rc-edit
```

**Windows (PowerShell):**

```powershell
& $zen -NoRcEdit
```

#### 7. Install from a Local Clone

You can also clone the Zen repository and execute the installer locally.

**Linux, macOS and Termux:**

```bash
git clone https://github.com/Jishith-dev/Zen.git
cd Zen
./install.sh -y
```

**Windows (PowerShell or CMD):**

Requires Git.

```powershell
git clone https://github.com/Jishith-dev/Zen.git
cd Zen
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

### Installer Options

The following options can be passed to the installers.

For shell installations, pass options after `bash -s --`. For PowerShell, first load the installer into `$zen`, then pass options after `& $zen`.

| Shell option | PowerShell option | Description |
|---|---|---|
| `--tag <tag>` | `-Tag <tag>` | Install a specific release tag. |
| `--branch <name>` | `-Branch <name>` | Install from a branch (latest commit, no VERSION check). |
| `--prefix <dir>` | `-Prefix <dir>` | Set the installation prefix. |
| `--force` | `-Force` | Force reinstallation, even if the same reference is installed. |
| `-y`, `--yes` | `-Yes`, `-y` | Automatically answer yes to prompts. |
| `--no-rc-edit` | `-NoRcEdit` | Skip shell configuration and PATH modifications. |
| `-h`, `--help` | `-Help`, `-h` | Display installer help. |

### Environment Variables

The installers also support environment variables for configuring installation behavior.

| Variable | Description |
|---|---|
| `ZEN_REF` | Same as `--tag` / `-Tag`. |
| `ZEN_PREFIX` | Same as `--prefix` / `-Prefix`. |
| `ZEN_REPO` | Override the Git repository URL. |
| `ZEN_INSTALL_DIR` | Override the installation directory (default: `~/.zen`). |

**Example (PowerShell):**

```powershell
$env:ZEN_REF = "v4.0.0-rc.1"
irm https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1 | iex
```

**Example (Linux, macOS and Termux):**

```bash
ZEN_REF=v4.0.0-rc.1 curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.sh | bash -s -- -y
```

### Requirements

Zen requires the following development tools:

- Git
- Node.js
- `pkg-config`
- LLVM 20 or later (`clang`, `llc`, `opt`)
- libcurl development headers

The installer automatically detects and configures missing dependencies when possible.

**Windows:**

- Git is installed through `winget`.
- Node.js and the MSYS2 toolchain are configured under `~\.zen-toolchain`.
- No administrator privileges are required for the Zen toolchain installation.
- If a dependency cannot be installed automatically, the installer displays the required manual installation steps and download links.

**Linux, macOS and Termux:**

Dependency installation depends on the available platform and package manager. Use `-y` to allow the installer to proceed without interactive confirmation.

---

### Verify Installation

After installation, open a new terminal and execute:

```bash
zen -v
```

To check the available commands:

```bash
zen -h
```

To verify that the compiler works, create a test file:

```zen
# main.zen

screen("Hello, Zen!")
```

Run it:

```bash
zen run main.zen
```

Expected output:

```text
Hello, Zen!
```