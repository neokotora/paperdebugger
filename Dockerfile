# Build Stage
FROM golang:1.24-bookworm AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /pd cmd/main.go

# Runtime Stage
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=builder /pd /pd
EXPOSE 6060
ENTRYPOINT ["/pd"]
