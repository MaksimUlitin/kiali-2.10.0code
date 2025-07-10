FROM golang:1.24.2-alpine AS builder

WORKDIR /app

COPY . .

RUN go mod download
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o kiali-binary kiali.go

FROM alpine:latest

WORKDIR /root/

COPY --from=builder /app/kiali-binary .

EXPOSE 20001

ENTRYPOINT ["./kiali-binary"]