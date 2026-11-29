FROM nginx:stable-alpine-slim
# pull patched alphine packages at build time (fixes CVEs with status "fixed")
# hadolint ignore=DL3017
RUN apk upgrade --no-cache
COPY index.html /usr/share/nginx/html/index.html
