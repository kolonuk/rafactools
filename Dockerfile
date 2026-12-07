# Static launcher served by unprivileged nginx (UID 101, port 8080). The
# planner and any other sub-app are separate services routed by sub-path in
# the dadock stack; this image only serves the menu at /.
FROM nginxinc/nginx-unprivileged:1.31-alpine

# The base image's own baked-in Alpine packages lag behind the upstream
# security repo (confirmed live, 2026-10-29: util-linux, libxml2, pcre2 and
# tiff all had CRITICAL/HIGH CVEs with a fixed version already published),
# which fails this repo's own Trivy gate on every build — the image never
# reaches GHCR. apk upgrade here, not a newer base tag, because the tag
# itself will lag again; this stays correct as long as Alpine's own
# security repo does. Root only for the upgrade — USER 101 (the nginx user, same user the
# base image already runs as) before anything else.
# Changes every CI run so a cached layer never freezes an old package set.
ARG APK_REFRESH=0
USER 0
RUN echo "refresh ${APK_REFRESH}" >/dev/null && apk update && apk upgrade --no-cache
USER 101

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html robots.txt /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 8080
