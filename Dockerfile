FROM oven/bun:1-alpine

# Instalar Python 3, pycryptodomex y utilidades de red para el protocolo ACP
RUN apk add --no-cache python3 py3-pip iproute2 iputils \
    && apk add --no-cache --virtual .build-deps gcc musl-dev python3-dev \
    && pip3 install --no-cache-dir --break-system-packages pycryptodomex \
    && apk del .build-deps

WORKDIR /app

COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile --production

COPY . .

EXPOSE 3000

CMD ["bun", "server.js"]
