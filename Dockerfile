FROM debian:12.4

# apt is pinned to a snapshot so wget is the 1.21.3-1+b2 build. Build for
# linux/amd64: the +b2 rebuild number exists only on amd64.
RUN printf '%s\n' \
        'deb [check-valid-until=no] http://snapshot.debian.org/archive/debian/20241001T000000Z/ bookworm main' \
        > /etc/apt/sources.list \
    && rm /etc/apt/sources.list.d/debian.sources \
    && apt-get -o Acquire::Retries=3 update \
    && apt-get install -y --no-install-recommends \
        wget=1.21.3-1+b2 \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY uptime-check.sh /app/uptime-check.sh
RUN chmod +x /app/uptime-check.sh

ENV CHECK_URL="https://monitor:up;check@status.example.com/health"

CMD ["/app/uptime-check.sh"]
