FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      lighttpd gcc libc6-dev libncurses-dev ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*

# FreeBASIC, in QBasic mode. Pinned by checksum.
ARG FBC_VERSION=1.10.1
RUN set -eux; \
    case "$(dpkg --print-architecture)" in \
      amd64) arch=x86_64;  sum=c801265229fb70c82a9c898c0cf2c0127ffb73e2982a6804b39f49fe8067774d ;; \
      arm64) arch=aarch64; sum=bb7491930c0db41b1b8dd292ba838fb78ab47456df4dd913832c28587731dea8 ;; \
      *) echo "?UNSUPPORTED ARCHITECTURE ERROR"; exit 1 ;; \
    esac; \
    curl -fsSL -o /tmp/fbc.tgz "https://downloads.sourceforge.net/project/fbc/FreeBASIC-${FBC_VERSION}/Binaries-Linux/FreeBASIC-${FBC_VERSION}-ubuntu-22.04-${arch}.tar.gz"; \
    echo "${sum}  /tmp/fbc.tgz" | sha256sum -c -; \
    mkdir /tmp/fbc; tar xzf /tmp/fbc.tgz -C /tmp/fbc --strip-components=1; \
    (cd /tmp/fbc && ./install.sh -i /usr/local); \
    rm -rf /tmp/fbc /tmp/fbc.tgz; \
    fbc --version | head -1

ENV LARAVEL_BASIC_CONTAINER=1

WORKDIR /app
EXPOSE 8000

CMD ["sh", "/app/docker/entrypoint.sh"]
