# Runtime image - using alpine for CA certificates
FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

# Install CA certificates for HTTPS requests
RUN apk add --no-cache ca-certificates

# Build args (passed by goreleaser)
ARG VERSION=dev
ARG COMMIT=none
ARG BUILD_DATE=unknown
ARG TARGETPLATFORM

# Copy the pre-built binary from goreleaser's build context
COPY ${TARGETPLATFORM}/heizsaison-oil /heizsaison-oil

# Expose metrics/status port
EXPOSE 8080

ENTRYPOINT ["/heizsaison-oil"]
CMD ["run"]
