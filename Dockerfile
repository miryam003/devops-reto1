
FROM golang:1.25-alpine AS build
WORKDIR /src
COPY . .
RUN go mod tidy \
 && CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -trimpath -ldflags="-s -w" -o /out/app .


FROM alpine:3.20
WORKDIR /app
COPY --from=build /out/app /app/app
COPY public/ /app/public/
EXPOSE 8080
CMD ["/app/app"]




