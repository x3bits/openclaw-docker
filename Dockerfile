FROM linuxserver/webtop:ubuntu-xfce

RUN apt-get -o Acquire::Retries=5 update \
    && apt-get install -y --no-install-recommends \
    curl \
    gnupg \
    python3 \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_current.x | bash - \
    && apt-get -o Acquire::Retries=5 update \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /config/.npm

RUN curl -fsSL https://openclaw.ai/install.sh | bash -s -- --no-onboard && rm -rf /config/.npm
RUN mkdir -p /custom-cont-init.d
COPY data/start_up.sh /custom-cont-init.d/custom_startup.sh
RUN chmod +x /custom-cont-init.d/custom_startup.sh