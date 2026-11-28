# syntax=docker/dockerfile:1
FROM rust:trixie AS build
WORKDIR /src

COPY . .
RUN cargo install --path . --root /app/

FROM debian:trixie-slim
WORKDIR /app
COPY --from=build /app/bin ./
ENTRYPOINT ["./health"]