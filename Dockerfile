# cloudflared voor 32-bit ARMv7 (o.a. MikroTik RB4011).
# Gebruikt de officiële binary van Cloudflare; er wordt niets gecompileerd.
FROM gcr.io/distroless/static-debian13:nonroot
ARG VERSION
ARG SHA256
ADD --chmod=755 --checksum=sha256:${SHA256} \
  https://github.com/cloudflare/cloudflared/releases/download/${VERSION}/cloudflared-linux-armhf \
  /usr/local/bin/cloudflared
# Updaten gaat via een nieuwe image, niet door de binary te vervangen.
ENV NO_AUTOUPDATE=true
ENTRYPOINT ["cloudflared"]
CMD ["tunnel", "run"]
