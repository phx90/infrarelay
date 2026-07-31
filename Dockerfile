# syntax=docker/dockerfile:1.7
FROM node:22.12.0-alpine3.21 AS dependencies
WORKDIR /workspace/app
COPY app/package*.json ./
RUN --mount=type=cache,target=/root/.npm npm install --ignore-scripts

FROM dependencies AS development
ENV NODE_ENV=development
COPY app/ ./
USER node
CMD ["npm", "run", "start:dev"]

FROM dependencies AS build
COPY app/ ./
RUN npm run build && npm prune --omit=dev

FROM node:22.12.0-alpine3.21 AS production
ENV NODE_ENV=production PORT=3000
WORKDIR /app
RUN apk add --no-cache tini && chown node:node /app
COPY --from=build --chown=node:node /workspace/app/node_modules ./node_modules
COPY --from=build --chown=node:node /workspace/app/dist ./dist
COPY --from=build --chown=node:node /workspace/app/package.json ./package.json
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 CMD wget -qO- http://127.0.0.1:3000/health || exit 1
ENTRYPOINT ["/sbin/tini", "--"]
CMD ["node", "dist/main.js"]
