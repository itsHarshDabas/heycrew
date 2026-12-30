# The whole hub in one image: the app for the browser and the server.
# Build it from the project root: docker build -f deploy/Dockerfile .

FROM debian:stable-slim AS build
# The same version as in .github/workflows/checks.yml.
ARG FLUTTER=3.44.4
RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl git unzip xz-utils \
  && git clone --quiet --depth 1 --branch $FLUTTER https://github.com/flutter/flutter /opt/flutter
ENV PATH=/opt/flutter/bin:$PATH
RUN flutter precache --web
WORKDIR /app
COPY . .
RUN flutter pub get
RUN cd heycrew_flutter \
  && flutter build web --no-web-resources-cdn --base-href / --output ../heycrew_server/web/app
RUN cd heycrew_server \
  && dart build cli --target bin/main.dart --output build \
  && mv build/bundle/bin/main build/bundle/bin/server

FROM debian:stable-slim
RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl \
  && rm -rf /var/lib/apt/lists/* \
  && useradd --system hub
WORKDIR /app
COPY --from=build /app/heycrew_server/build/bundle/ ./
COPY --from=build /app/heycrew_server/config/production.yaml config/production.yaml
COPY --from=build /app/heycrew_server/web/ web/
COPY --from=build /app/heycrew_server/migrations/ migrations/
COPY --from=build /app/heycrew_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml
USER hub
EXPOSE 8080 8082
HEALTHCHECK --interval=10s --timeout=5s --start-period=30s CMD curl -fsS http://localhost:8080/ || exit 1
ENTRYPOINT ["./bin/server", "--mode=production", "--apply-migrations"]
