FROM golang:1.26-alpine AS builder

WORKDIR /src

COPY . .

RUN go build -o /usr/local/bin/hello .

CMD ["hello"]

# --------------secon stage-------------------
FROM alpine:3 AS runtime

COPY --from=builder /usr/local/bin/hello /usr/local/bin/hello

CMD ["hello"]
