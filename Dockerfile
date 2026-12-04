# syntax=docker/dockerfile:1

FROM node:22.13.1-alpine

RUN apk add --no-cache bash
RUN apk update

WORKDIR /app
COPY . .
RUN npm install -g pnpm@10.33.2
RUN pnpm install --frozen-lockfile
RUN pnpm run lint
RUN pnpm run build
RUN chmod +x appStartUp.sh
USER node
CMD ./appStartUp.sh
