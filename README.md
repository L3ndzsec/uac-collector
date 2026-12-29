```
██╗   ██╗ █████╗  ██████╗           ██████╗ ██████╗ ██╗     ██╗     ███████╗ ██████╗████████╗ ██████╗ ██████╗
██║   ██║██╔══██╗██╔════╝          ██╔════╝██╔═══██╗██║     ██║     ██╔════╝██╔════╝╚══██╔══╝██╔═══██╗██╔══██╗
██║   ██║███████║██║       █████╗  ██║     ██║   ██║██║     ██║     █████╗  ██║        ██║   ██║   ██║██████╔╝
██║   ██║██╔══██║██║       ╚════╝  ██║     ██║   ██║██║     ██║     ██╔══╝  ██║        ██║   ██║   ██║██╔══██╗
╚██████╔╝██║  ██║╚██████╗          ╚██████╗╚██████╔╝███████╗███████╗███████╗╚██████╗   ██║   ╚██████╔╝██║  ██║
 ╚═════╝ ╚═╝  ╚═╝ ╚═════╝           ╚═════╝ ╚═════╝ ╚══════╝╚══════╝╚══════╝ ╚═════╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝
```

# uac-collector

**UAC Live Response Collection Wrapper for MDE**

A lightweight Bash script that extracts and runs [UAC (Unix-like Artifacts Collector)](https://github.com/tclahr/uac) directly on a Linux endpoint via **Microsoft Defender for Endpoint (MDE) Live Response** — no manual setup, no staging directory changes. Run it, grab the archive.

---

## Overview

`uac-mde-collect.sh` is a single-purpose wrapper that:

1. Extracts the UAC archive from the MDE response working directory
2. Runs UAC with the **`ir_triage`** profile against the endpoint
3. Writes the output archive and log to `/tmp`
4. Prints the `getfile` retrieval commands

Pairs naturally with [uac-linux-triage](https://github.com/L3ndzsec/uac-linux-triage) — use this script to collect, then use the triage parser to process the output.

---

## Prerequisites

- Microsoft Defender for Endpoint tenant with **Live Response** enabled
- UAC 3.4.0 archive — obtain from [github.com/tclahr/uac](https://github.com/tclahr/uac/releases)
- Both files uploaded to the **MDE Live Response library**

---

## Setup

Upload both files to the MDE Live Response library:

```
putfile uac-3.4.0.tar.gz
putfile uac-mde-collect.sh
```

---

## Usage

Connect to the target Linux host via MDE Live Response and run:

```
run uac-mde-collect.sh
```

When complete, the script prints the retrieval commands:

```
getfile /tmp/uac-<HOSTNAME>-linux-<timestamp>.tar.gz
getfile /tmp/uac-<HOSTNAME>-linux-<timestamp>.log
```

---

## Workflow

| Step | Action |
|---|---|
| 1 | Extracts `uac-3.4.0.tar.gz` from `/var/opt/microsoft/mdatp/response/` |
| 2 | Runs `./uac -p ir_triage` targeting the full filesystem |
| 3 | Writes the output archive and log to `/tmp` |
| 4 | Prints `getfile` commands for both files |

---

## Output

| File | Description |
|---|---|
| `/tmp/uac-<HOSTNAME>-linux-<timestamp>.tar.gz` | Full UAC artifact collection archive |
| `/tmp/uac-<HOSTNAME>-linux-<timestamp>.log` | UAC run log |

Archive naming follows the UAC default convention: `uac-<hostname>-linux-<YYYYMMDDHHmm>`.

---

## Limitations

- UAC version is hardcoded to `3.4.0` — update the script if using a different release
- Requires write access to `/tmp` on the target host
- Subject to MDE Live Response session time limits for large collections
- The `ir_triage` profile collects broadly — collection time varies by host activity and disk size

---

## Disclaimer

This tool is intended for **authorized incident response and forensic investigations only**. Ensure you have proper authorization before deploying on any endpoint.
