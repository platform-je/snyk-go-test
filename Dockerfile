FROM golang:1.19 AS build

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -o /app .

# Imagen base antigua a propósito para las pruebas de Snyk Container.
FROM gcr.io/distroless/static-debian12

COPY --from=build /app /app

EXPOSE 8080

CMD ["/app"]
