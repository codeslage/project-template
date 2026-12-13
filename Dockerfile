# Beispiel-App der Vorlage: ohne Abhängigkeiten zur Laufzeit, ohne Root, mit HEALTHCHECK.
# Basis-Image per Digest des Multi-Arch-Index gepinnt (wie in werkstatt), Updates über Dependabot.
FROM node:24-alpine@sha256:0b019592717d952c939500c73f855a8441f7b6d0b9ad4b4cdcaf086c7de477c4
ENV NODE_ENV=production PORT=3000
WORKDIR /app
COPY package.json ./
COPY src src
USER node
EXPOSE 3000
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null "http://127.0.0.1:${PORT}/health" || exit 1
CMD ["node", "src/main.ts"]
