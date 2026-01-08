# Docker Gemini CLI Switcher

[![Docker Build](https://img.shields.io/badge/docker-build-blue.svg)](https://hub.docker.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Overview

This project provides a Docker-based wrapper for running [gemini-cli](https://github.com/google/gemini-cli), allowing seamless switching between multiple Google accounts (for example, work and personal Gmail accounts). By isolating each account in its own container, it helps avoid quota limitations and environment conflicts.

`gemini-cli` is a command-line tool for interacting with the Google Gemini API. This Docker wrapper ensures that each container operates independently, making it particularly suitable for developers or users managing multiple accounts.

## Key Features

* **Environment isolation**: Each Docker container uses independent authentication credentials.
* **Multi-account switching**: Use corporate quotas during work hours and personal quotas outside of work.
* **Simple deployment**: One-command build and run workflow.

## Prerequisites

* [Docker](https://www.docker.com/) installed.
* A Google account with access to the Gemini API (or a valid API key).

## Installation

1. Clone this repository:

```bash
git clone https://github.com/yourusername/docker-gemini-cli.git
cd docker-gemini-cli
```

2. Build the Docker image:

```bash
docker build -t gemini-cli . --no-cache
```

## Usage

### Run a container with a company account

```bash
docker run --rm -it \
  -v $(pwd):/app \
  -v ./company-gemini:/root/.gemini \
  gemini-cli
```

* On first run, you will be prompted to sign in using your company Gmail account.
* `-v ./company-gemini:/root/.gemini`: Persists company account configuration and credentials.

### Run a container with a personal account

```bash
docker run --rm -it \
  -v $(pwd):/app \
  -v ./personal-gemini:/root/.gemini \
  gemini-cli
```

* Sign in using your personal Gmail account.
* You can run both company and personal containers simultaneously in different terminals.

### Advanced Usage

* **Using an API key**:
  Set the environment variable when running the container:

  ```bash
  docker run ... -e GEMINI_API_KEY="your_key" ...
  ```
* **Chat history**:
  Stored under `~/.gemini/tmp/` in the mounted volume, isolated by project hash.

## Notes

* Ensure compliance with Google’s terms of service and avoid abuse of multiple accounts.
* Rebuild the Docker image when `gemini-cli` is updated.

## License

MIT License — see the [LICENSE](LICENSE) file for details.
