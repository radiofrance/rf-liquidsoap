FROM ghcr.io/savonet/liquidsoap:v2.4.7@sha256:df13c9fd44a38b0dc5f7bf6f9123906384bd7618041647ca3fa999d8e1b94797

LABEL org.opencontainers.image.source="https://github.com/radiofrance/rf-liquidsoap"
LABEL org.opencontainers.image.description="Liquidsoap with the rf-liquidsoap scripts, installed as on the Radio France transcoders, and the ffmpeg of the SRT callers, to run transcoders and SRT callers in tests."
LABEL org.opencontainers.image.licenses="CECILL-B"

# Static ffmpeg build of the production SRT callers, installed in /opt/ffmpeg
ENV FFMPEG_VERSION="6.1"
ENV FFMPEG_CHECKSUM="a25bc0be63bea69a5de2bbe7fb17989c872e48c053c692a3f20ead3c6afe6184"

# Production transcoders, on Debian trixie like this image:
# - the ffmpeg libraries of deb-multimedia, for the libfdk_aac encoder,
# - the scripts in /etc/rf-liquidsoap/scripts, the radios in /etc/rf-liquidsoap/conf,
# - run with: liquidsoap /etc/rf-liquidsoap/conf/<radio>.liq /etc/rf-liquidsoap/scripts/transcoder/00-live.liq --unsafe
ENV DMO_KEYRING_VERSION="2024.9.1"
ENV DMO_KEYRING_CHECKSUM="8dc6cbb266c701cfe58bd1d2eb9fe2245a1d6341c7110cfbfe3a5a975dcf97ca"
ENV LIQ_CACHE_USER_DIR="/var/rf-liquidsoap"

USER root

SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN set -x \
  && apt-get update \
  && apt-get install -y --no-install-recommends curl xz-utils \
  && curl -sSL "https://deb-multimedia.org/pool/main/d/deb-multimedia-keyring/deb-multimedia-keyring_${DMO_KEYRING_VERSION}_all.deb" \
    -o /tmp/dmo-keyring.deb \
  && echo "${DMO_KEYRING_CHECKSUM}  /tmp/dmo-keyring.deb" | sha256sum -c - \
  && apt-get install -y --no-install-recommends /tmp/dmo-keyring.deb \
  && printf 'Types: deb\nURIs: https://www.deb-multimedia.org\nSuites: trixie\nComponents: main non-free\nSigned-By: /usr/share/keyrings/deb-multimedia-keyring.pgp\n' \
    > /etc/apt/sources.list.d/deb-multimedia.sources \
  && apt-get update \
  # like the production transcoders: the libraries of Liquidsoap come from deb-multimedia
  && apt-get dist-upgrade -y --no-install-recommends \
  && apt-get install -y --no-install-recommends ffmpeg \
  && mkdir -p /etc/rf-liquidsoap/conf "${LIQ_CACHE_USER_DIR}" \
  && chown liquidsoap "${LIQ_CACHE_USER_DIR}" \
  # the build of production, published by Radio France: johnvansickle.com no longer serves 6.1
  && curl -sSL "https://rf-artifacts-production.s3.eu-west-3.amazonaws.com/ffmpeg/ffmpeg-${FFMPEG_VERSION}-amd64-static.tar.xz" \
    -o /tmp/ffmpeg.tar.xz \
  && echo "${FFMPEG_CHECKSUM}  /tmp/ffmpeg.tar.xz" | sha256sum -c - \
  && tar -xJf /tmp/ffmpeg.tar.xz -C /opt \
  && ln -s "/opt/ffmpeg-${FFMPEG_VERSION}-amd64-static" /opt/ffmpeg \
  && rm -f /tmp/dmo-keyring.deb /tmp/ffmpeg.tar.xz \
  && apt-get remove -y --purge curl xz-utils \
  && apt-get autoremove -y \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

COPY scripts/ /etc/rf-liquidsoap/scripts/

USER liquidsoap

ENTRYPOINT ["/usr/bin/liquidsoap"]
