FROM node:18.19.1-bullseye as build

WORKDIR /app

COPY dist/nodejs-app.tar.gz /tmp/app.tar.gz

RUN tar -xzf /tmp/app.tar.gz -C /app  \
    && npm ci --omit=dev \
    && rm /tmp/app.tar.gz

EXPOSE 3000

FROM node:18.19.1-bullseye-slim

COPY --from=build /app /app

CMD ["npm","start"]

