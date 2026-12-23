#!/bin/bash
# Installa le dipendenze di sistema per Playwright (Chrome/Chromium)
apt-get update && apt-get install -y \
    libnss3 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    libgbm1 \
    libpango-1.0-0 \
    libcairo2 \
    libasound2 \
    libxshmfence1 \
    fonts-liberation \
    libappindicator3-1 \
    xdg-utils \
    wget \
    unzip

# Ora installa le librerie Python
pip install --no-cache-dir -r requirements.txt

# Infine scarica i motori browser
playwright install chromium
