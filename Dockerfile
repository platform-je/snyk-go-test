FROM golang:1.19 AS build

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -o /app .

# Imagen base antigua a propósito para las pruebas de Snyk Container.
FROM alpine:3.12

COPY --from=build /app /app

USER 65534:65534

EXPOSE 8080

CMD ["/app"]
