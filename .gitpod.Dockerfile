# Use a Node LTS image
FROM node:20-bullseye

# Install browsers required by Playwright
RUN apt-get update && \
    apt-get install -y wget curl libnss3 libatk1.0-0 libatk-bridge2.0-0 libx11-xcb1 libxcomposite1 libxdamage1 libxrandr2 libgbm1 libasound2 libcups2 libdrm2 libxss1 libgtk-3-0 libxkbcommon0 libu2f-udev libxshmfence1 libpangocairo-1.0-0 libpango-1.0-0 fonts-liberation && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace