FROM node:18.19.1-bullseye as build

WORKDIR /app

COPY dist/nodejs-app.tar.gz /tmp/app.tar.gz

RUN tar -xzf /tmp/app.tar.gz -C /app  \
    && npm ci --omit=dev \
    && rm /tmp/app.tar.gz


FROM node:18.19.1-bullseye-slim

WORKDIR /app

COPY --from=build /app /app

EXPOSE 3000

CMD ["npm","start"]

