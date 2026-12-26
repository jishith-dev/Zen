
# Zen Development & Release Workflow

This document describes the standard workflow for developing Zen, preparing releases, generating source checksums, and synchronizing Git branches.

## 1. Git Branches

- `dev` — Active development branch.
- `main` — Release branch.

Development happens on `dev`. Releases are prepared by merging `dev` into `main`.

## 2. Adding and Committing Changes

Check the current branch and working tree:

~~~powershell
git branch
git status
~~~

Add specific files or directories:

~~~powershell
git add <file-or-directory>
~~~

Or add all changes:

~~~powershell
git add .
~~~

Commit and push:

~~~powershell
git commit -m "type: describe changes"
git push origin dev
~~~

## 3. Preparing a Release

Switch to `main` and update it:

~~~powershell
git switch main
git pull origin main
~~~

Merge development changes:

~~~powershell
git merge --no-ff dev -m "merge: prepare Zen vX.Y.Z release"
~~~

Make any final release documentation or version changes.

Commit those changes before generating checksums.

## 4. Generating Source Checksums

The checksum manifest must represent the actual Git repository contents, not Windows working-tree files.

Generate checksums from a Git archive to avoid Windows line-ending conversion issues.

Run from the repository root in PowerShell:

~~~powershell
$tmp = "$env:TEMP\zen-checksum-source"
$archive = "$env:TEMP\zen-source.tar"

if (Test-Path $tmp) {
    Remove-Item $tmp -Recurse -Force
}

if (Test-Path $archive) {
    Remove-Item $archive -Force
}

New-Item -ItemType Directory -Path $tmp | Out-Null

git archive --format=tar HEAD -o $archive
tar -xf $archive -C $tmp

$lines = git ls-files |
    Where-Object { $_ -ne "SHA256SUMS" } |
    ForEach-Object {
        $file = Join-Path $tmp $_
        $hash = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLower()
        "$hash  $_"
    }

[IO.File]::WriteAllText(
    "$PWD\SHA256SUMS",
    ($lines -join "`n") + "`n",
    [Text.Encoding]::ASCII
)

Remove-Item $tmp -Recurse -Force
Remove-Item $archive -Force
~~~

Commit and push the updated manifest:

~~~powershell
git add SHA256SUMS
git commit -m "build: regenerate source checksums"
git push origin main
~~~

**Important:** Generate checksums only after all other release files have been finalized and committed. If any tracked file changes afterward, regenerate the manifest.

## 5. Creating a Release Tag

Create an annotated tag pointing to the final release commit:

~~~powershell
git tag -a vX.Y.Z -m "Zen vX.Y.Z"
git push origin vX.Y.Z
~~~

Only create the tag after the checksum manifest has been committed.

## 6. Synchronizing Development

After publishing the release branch, merge `main` back into `dev`:

~~~powershell
git switch dev
git merge --no-ff main -m "merge: sync dev with vX.Y.Z release"
git push origin dev
~~~

## 7. Final Verification

Fetch the latest remote state:

~~~powershell
git fetch origin
git status
git branch -vv
~~~

Verify that both branches are synchronized with their remote tracking branches and the working tree is clean.

Verify the release tag:

~~~powershell
git rev-parse "vX.Y.Z^{commit}"
git ls-remote --tags origin "vX.Y.Z*"
~~~

The peeled remote tag (`^{}`) must point to the same commit as the local tag.

## 8. Checksum Verification

On Linux or Termux, from a clean checkout of the intended release:

~~~bash
sha256sum -c SHA256SUMS
~~~

Every listed file must report `OK`.

Never bypass checksum verification during installation.