# ---- Build Stage ----
FROM golang:1.24 AS builder

WORKDIR /build

# copy module files for cache friendly
COPY go.mod go.sum ./
RUN go mod download

# copy source code to work dir
COPY . .

# compile the binary 
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app

# ---- runtime Stage ----
FROM alpine:3.19

WORKDIR /app 

# copy from build stage
COPY --from=builder /build/app .

#expose app port
EXPOSE 8080

# run the compiled app
CMD ["./app"]
