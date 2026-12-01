FROM ghcr.io/jacq-system/symfony-base:main@sha256:8bae9980487c6758289ba7867d6e3c57968ef52aef4ad3adfb596d7abe5a94fc
LABEL org.opencontainers.image.source=https://github.com/jacq-system/symfony
LABEL org.opencontainers.image.description="JACQ herbarium service Symfony"
ARG GIT_TAG
ENV GIT_TAG=$GIT_TAG

COPY  --chown=www:www htdocs /app
RUN chmod -R 777 /app/var
