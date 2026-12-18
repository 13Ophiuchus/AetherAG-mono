FROM docker.io/library/swift:6.4.2-noble@sha256:97b9d09f1e922ee794067ea8eec4874083c97d2d5027a6a409e398d82ebca016 AS builder
WORKDIR /mono
COPY AGWallet ./AGWallet
COPY AetherShared ./AetherShared
COPY solana-swift-concurrency ./solana-swift-concurrency
COPY web3swift-concurrency ./web3swift-concurrency
COPY flow-swift-macos ./flow-swift-macos
COPY AetherAG/Package.swift ./AetherAG/Package.swift
COPY AetherAG/Package.resolved ./AetherAG/Package.resolved
WORKDIR /mono/AetherAG
RUN swift package resolve
COPY AetherAG/Sources ./Sources
COPY AetherAG/Public ./Public
COPY AetherAG/Tests ./Tests
RUN swift build -c release --product AetherAGMailServerRun
# Collect every SwiftPM resource bundle; Bundle.module on Linux looks for them beside the executable.
RUN set -eux; \
    mkdir -p /out/bundles; \
    find .build -maxdepth 4 \( -name '*.resources' -o -name '*.bundle' \) -print; \
    find .build/out/Products -maxdepth 2 -type d -path '*/Release-linux-*/*.bundle' -exec cp -R -t /out/bundles {} +; \
    test -n "$(ls -A /out/bundles)"; \
    ls -la /out/bundles
FROM ubuntu:24.04
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends libssl3 libz-dev libsqlite3-0 ca-certificates curl \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --system --uid 10001 --no-create-home --shell /usr/sbin/nologin aether
COPY --from=builder /usr/lib/swift/linux /usr/lib/swift/linux
COPY --from=builder /mono/AetherAG/.build/release/AetherAGMailServerRun ./AetherAGMailServerRun
COPY --from=builder /out/bundles/ ./
COPY --from=builder /mono/AetherAG/Public ./Public
RUN mkdir -p /app/Resources
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["./AetherAGMailServerRun"]
CMD ["serve", "--env", "production", "--hostname", "0.0.0.0", "--port", "8080"]
