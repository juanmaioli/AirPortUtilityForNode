FROM node:22-alpine

# Instalar Python 3, pycryptodomex y utilidades de red para el protocolo ACP
RUN apk add --no-cache python3 py3-pip iproute2 iputils \
    && apk add --no-cache --virtual .build-deps gcc musl-dev python3-dev \
    && pip3 install --no-cache-dir --break-system-packages pycryptodomex \
    && apk del .build-deps

WORKDIR /app

COPY package.json package-lock.json* ./
RUN npm install --omit=dev

COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
