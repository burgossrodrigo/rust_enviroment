# Build stage
FROM rust:1.85-slim as builder

WORKDIR /app

# Copy manifests
COPY Cargo.toml ./

# Copy source code
COPY src ./src

# Build the application
RUN cargo build --release

# Runtime stage
FROM debian:bookworm-slim

WORKDIR /app

# Copy the binary from builder
COPY --from=builder /app/target/release/docker /app/docker

# Set environment variable (can be overridden at runtime)
ENV SEGREDO=""

# Run the application
CMD ["/app/docker"]
