# Tessera: Next.js + Socket.IO game server in one container.
FROM node:22-bookworm-slim AS build
WORKDIR /app
COPY package.json package-lock.json ./
COPY prisma ./prisma
COPY prisma.config.ts ./
RUN npm ci
COPY . .
# Production builds need the legal details at build time (NEXT_PUBLIC_* is inlined).
ARG NEXT_PUBLIC_LEGAL_OPERATOR
ARG NEXT_PUBLIC_LEGAL_ADDRESS
ARG NEXT_PUBLIC_LEGAL_EMAIL
ARG NEXT_PUBLIC_LEGAL_COUNTRY
ARG NEXT_PUBLIC_APP_NAME
ENV NEXT_PUBLIC_LEGAL_OPERATOR=$NEXT_PUBLIC_LEGAL_OPERATOR \
    NEXT_PUBLIC_LEGAL_ADDRESS=$NEXT_PUBLIC_LEGAL_ADDRESS \
    NEXT_PUBLIC_LEGAL_EMAIL=$NEXT_PUBLIC_LEGAL_EMAIL \
    NEXT_PUBLIC_LEGAL_COUNTRY=$NEXT_PUBLIC_LEGAL_COUNTRY \
    NEXT_PUBLIC_APP_NAME=$NEXT_PUBLIC_APP_NAME
RUN npm run build

FROM node:22-bookworm-slim
WORKDIR /app
ENV NODE_ENV=production PORT=3000
COPY --from=build /app /app
EXPOSE 3000
# Apply the schema (refuses data-dropping changes), then start the server.
CMD ["sh", "-c", "npx prisma db push && npm start"]
