# Zen Development Workflow

## 1. Branches

| Branch | Purpose | How changes get in |
|---|---|---|
| `main` | Released, stable code | Pull request from `dev` only |
| `dev` | Integration | Pull request (contributors) or direct push (maintainer) |
| `fix/*`, `feat/*` | Your work | Branched from `dev` |

## 2. Setup

### Windows (PowerShell)

Set the toolchain path for the current session:

```powershell
$env:PATH = "$HOME\.zen-toolchain\msys64\ucrt64\bin;$env:PATH"
```

For AddressSanitizer (ASan), use `clang64` instead. `ucrt64` cannot link it.

```powershell
$env:PATH = "$HOME\.zen-toolchain\msys64\clang64\bin;$env:PATH"
```

Install the `clang64` packages once:

```powershell
& "$HOME\.zen-toolchain\msys64\usr\bin\pacman.exe" -S mingw-w64-clang-x86_64-clang mingw-w64-clang-x86_64-llvm mingw-w64-clang-x86_64-compiler-rt mingw-w64-clang-x86_64-curl mingw-w64-clang-x86_64-openssl mingw-w64-clang-x86_64-libmariadbclient
```

### Termux

```bash
pkg install git nodejs clang llvm openssl libcurl mariadb gh
```

### Ubuntu / Debian / WSL

```bash
sudo apt install git nodejs clang llvm libcurl4-openssl-dev libssl-dev libmariadb-dev
```

### Check

```bash
node --version
clang --version
opt --version
```

## 3. Run your local compiler

Call `bin/zen.js` from your clone, so you test your changes and not an installed `zen`.

```powershell
node C:\Projects\zen\bin\zen.js run test.zen
```

```bash
node ~/zen/bin/zen.js run test.zen
```

Replace the path with wherever you cloned the repo.

## 4. AddressSanitizer

Use it for crashes, garbage output, exit code `0xC0000374` (`-1073740940`) or segfaults.

```bash
node <repo>/bin/zen.js run test.zen --flags -fsanitize=address -g -fno-omit-frame-pointer
```

### Reading a report

| Part | Meaning |
|---|---|
| Error type | `heap-use-after-free`, `heap-buffer-overflow`, etc. |
| `READ` / `WRITE` stack | Where the bad access happened |
| `freed by` | Who released it, often the real bug |
| `previously allocated by` | Where the object came from |

### If the report makes no sense

`zenArc.c` recycles small blocks (short strings, list headers), which hides bugs from ASan. In `zen_release`, temporarily change:

```c
if (h->small && zen_cache_n < ZEN_CACHE_MAX)
```

to:

```c
if (h->small && zen_cache_n < 0)
```

Restore it before committing.

A clean ASan run is not proof. Always run once **without** the flags too, and check the exit code (`$LASTEXITCODE` or `echo $?`).

## 5. Test all packages

Each package in `.zen_packages` with a `test.zen` is run under ASan. Server tests are stopped after 2 minutes.

### Windows

```powershell
$env:PATH = "$HOME\.zen-toolchain\msys64\clang64\bin;$env:PATH"
$ZEN = "C:\Projects\zen\bin\zen.js"

$results = Get-ChildItem "$HOME\.zen_packages" -Directory |
  Where-Object { Test-Path "$($_.FullName)\test.zen" } |
  ForEach-Object {
    $dir = $_.FullName
    $p = Start-Process node -WorkingDirectory $dir -NoNewWindow -PassThru `
      -ArgumentList "`"$ZEN`" run test.zen --flags -fsanitize=address -g -fno-omit-frame-pointer" `
      -RedirectStandardOutput "$dir\asan.log" -RedirectStandardError "$dir\asan.err"
    $null = $p.Handle
    $done = $p.WaitForExit(120000)
    if (-not $done) { taskkill /T /F /PID $p.Id | Out-Null; $p.WaitForExit() }
    [pscustomobject]@{
      Package = $_.Name
      Exit    = if ($done) { $p.ExitCode } else { "timeout" }
      ASan    = [bool](Select-String -Path "$dir\asan.log", "$dir\asan.err" -Pattern "ERROR: AddressSanitizer" -Quiet)
    }
  }

$results | Format-Table -AutoSize
```

### Termux / Linux

```bash
ZEN="$HOME/zen/bin/zen.js"

for d in "$HOME"/.zen_packages/*/; do
  [ -f "$d/test.zen" ] || continue
  (cd "$d" && timeout 120 node "$ZEN" run test.zen --flags -fsanitize=address -g -fno-omit-frame-pointer > asan.log 2>&1)
  code=$?
  asan=no
  grep -q "ERROR: AddressSanitizer" "$d/asan.log" && asan=YES
  echo "$(basename "$d") exit=$code asan=$asan"
done
```

Exit `124` means timeout.

## 6. Rules for C runtime and packages

- A `string` returned to Zen must come from `zen_string_new` or `zen_string_alloc`. Never return `malloc`, `strdup`, a literal, a static buffer or library-owned memory.
- Declare it in packages with `char *zen_string_new(const char *s);`.
- Return `""` instead of `NULL` for a failed `string` result.
- Do not rely on `/dev/urandom` or other POSIX-only features. Code must build on Windows, Linux and Termux.

## 7. Contributing (pull request)

Fork the repo on GitHub, then:

```bash
git clone <your-fork-url> zen
cd zen
git remote add upstream <main-repo-url>
git fetch upstream
git switch -c fix/short-name upstream/dev
```

Fix, test (sections 3 to 5), then check what changed:

```bash
git status
git diff
git ls-files --others --exclude-standard
```

Stage files by name and verify:

```bash
git add path/to/file1 path/to/file2
git status
git diff --cached --stat
```

Do not commit `asan.log`, `asan.err`, binaries or temporary `.ll` files.

```bash
git commit -m "fix: short description"
git push -u origin fix/short-name
```

Open a pull request **into `dev`**, not `main`. Include what was broken, how you fixed it, and which platforms you tested.

## 8. Maintainer flow

```bash
git switch dev
git pull --ff-only origin dev
git status
git add path/to/file1 path/to/file2
git diff --cached --stat
git commit -m "fix: short description"
git push origin dev
```

To release, open a pull request from `dev` into `main`:

```bash
gh pr create --base main --head dev --title "v4.1.0-beta" --body "Release notes"
```

## 9. Release and SHA-256 checksums

Run after the release PR is merged. Change the version each time.

### Tag

```bash
git switch main
git pull --ff-only origin main
git status
git tag -a v4.1.0-beta -m "v4.1.0-beta"
git push origin v4.1.0-beta
```

### Generate (Termux / Linux)

```bash
V=4.1.0-beta
rm -rf dist && mkdir dist
git archive --prefix="zen-$V/" -o "dist/zen-$V.zip" "v$V"
git archive --prefix="zen-$V/" -o "dist/zen-$V.tar.gz" "v$V"
(cd dist && sha256sum zen-* > SHA256SUMS && sha256sum -c SHA256SUMS)
```

### Generate (Windows)

```powershell
$V = "4.1.0-beta"
if (Test-Path dist) { Remove-Item dist -Recurse -Force }
New-Item -ItemType Directory dist | Out-Null
git archive --prefix="zen-$V/" -o "dist/zen-$V.zip" "v$V"
git archive --prefix="zen-$V/" -o "dist/zen-$V.tar.gz" "v$V"
$lines = Get-ChildItem dist -Filter "zen-*" | ForEach-Object {
  "{0}  {1}" -f (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower(), $_.Name
}
[IO.File]::WriteAllText("$PWD\dist\SHA256SUMS", ($lines -join "`n") + "`n")
Get-Content dist\SHA256SUMS
```

### Publish

```bash
gh release create v4.1.0-beta dist/* --title "v4.1.0-beta" --notes "Release notes" --prerelease
```

Drop `--prerelease` for stable versions. Do not commit `dist/`.

### Verify a download

Put the downloaded files and `SHA256SUMS` in one folder.

```bash
sha256sum -c --ignore-missing SHA256SUMS
```

```powershell
Get-Content SHA256SUMS | ForEach-Object {
  $hash, $file = $_ -split '\s+', 2
  if (Test-Path $file) {
    "{0}: {1}" -f $file, $(if ((Get-FileHash $file).Hash -eq $hash) { "OK" } else { "FAILED" })
  }
}
```

## 10. Checklist

- [ ] Runs without ASan, exit code `0`
- [ ] Runs clean with ASan
- [ ] Temporary debug code and cache change removed
- [ ] `git status` shows only intended files
- [ ] Version and changelog updated
- [ ] Pull request targets the correct branch