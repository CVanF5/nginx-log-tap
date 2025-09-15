# Stage 1: Build the Go application
FROM golang:alpine AS builder

WORKDIR /app
COPY main.go go.mod ./
RUN go build -o nginx-log-tap main.go

# Stage 2: Create the final image based on nginx
FROM nginx:alpine

# Copy the Go binary into the image
COPY --from=builder /app/nginx-log-tap /usr/local/bin/nginx-log-tap

# The nginx-log-tap binary is available in the image at /usr/local/bin/nginx-log-tap.
# Start it manually as needed; nginx will start as usual.
