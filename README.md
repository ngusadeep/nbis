# NBIS — NIST Biometric Image Software

NIST Fingerprint Software: reference implementation for fingerprint image processing, matching, and quality (ANSI/NIST, WSQ, JPEG 2000, NFIQ, etc.). Public domain.

## Requirements

- **Build:** GNU Make, GCC, standard Unix tools
- **Optional (recommended):** CMake — to build OpenJP2 for JPEG 2000 support (e.g. `mindtct`, `nfseg`, `chkan2k`, `dpyimage`)
- **Optional:** X11 development (e.g. `libx11-dev`) — for the `dpyimage` viewer

## Configure

Before first build, set paths and options in **`rules.mak`** (or run the project’s setup script if provided):

- `DIR_ROOT` — this source tree
- `FINAL_INSTALLATION_DIR` — install prefix (e.g. `/opt/nbis`)
- `X11_INC` / `X11_LIB` — for X11 (e.g. `/usr/include`, `-L/usr/lib -lX11`)

## Build

```bash
make config
make it
```

- **`make config`** — checks directory layout, creates `exports/` and package `p_rules.mak`, runs package configs.
- **`make it`** — builds all libraries and binaries.

If **OpenJP2** is not built (no CMake or no `openjp2/.../build/`), the build skips binaries that need it (e.g. `mindtct`, `nfseg`, `chkan2k`, `dpyimage`, `nfiq`, `pcasys`, `mkoas`) and continues. To get them, install CMake, run `make config` again, then `make it`.

## Install

```bash
sudo make install LIBNBIS=yes
```

Installs headers, libraries, binaries, man pages, and runtime data under `FINAL_INSTALLATION_DIR`. Create the directory first if needed, e.g.:

```bash
sudo mkdir -p /opt/nbis
```

## Packages

| Package    | Description                    |
|-----------|--------------------------------|
| ijg       | JPEG (libjpeg)                |
| png       | PNG, zlib                      |
| openjp2   | JPEG 2000 (optional, needs CMake) |
| commonnbis| Shared utilities, FFT, etc.    |
| an2k      | ANSI/NIST 2007                 |
| bozorth3  | Fingerprint matching           |
| imgtools  | Image tools (cwsq, dwsq, …)    |
| mindtct   | Minutiae detection             |
| nfseg     | Fingerprint segmentation       |
| nfiq      | NFIQ quality                   |
| pcasys    | PCA/MLP tools                  |

## Clean

```bash
make clean
```

Removes built objects and binaries under each package and under `exports/`.

## License

Public domain (NIST, U.S. Government). See source and `doc/` for full notices.
