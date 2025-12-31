FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm ci

# Install adapter-node for production
RUN npm install -D @sveltejs/adapter-node

COPY . .
# Use production config for build
RUN mv svelte.config.js svelte.config.dev.js && \
    mv svelte.config.prod.js svelte.config.js && \
    npm run build:docker && \
    mv svelte.config.dev.js svelte.config.js
RUN npm prune --production

FROM node:20-alpine

WORKDIR /app

COPY --from=builder /app/build build/
COPY --from=builder /app/node_modules node_modules/
COPY package.json .

EXPOSE 3000

ENV NODE_ENV=production

CMD [ "node", "build" ]
