# syntax=docker/dockerfile:1

########################
# Build rtlamr binary  #
########################
FROM golang:1.22-alpine AS build
RUN apk add --no-cache git
# Build latest rtlamr to /go/bin/rtlamr
RUN go install github.com/bemasher/rtlamr@latest

########################
# Runtime image        #
########################
FROM alpine:3.20
# rtl_tcp comes from rtl-sdr; add certs in case rtlamr hits HTTPS endpoints later
RUN apk add --no-cache rtl-sdr ca-certificates tzdata netcat-openbsd

# Copy rtlamr into the runtime image
COPY --from=build /go/bin/rtlamr /usr/local/bin/rtlamr

# rtl_tcp listens on 1234 by default
EXPOSE 1234

# No default command — choose at runtime (examples below)
# ENTRYPOINT ["sh"]

