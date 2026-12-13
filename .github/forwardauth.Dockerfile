# The upstream image with ONE file replaced: /server, built from this branch by
# .github/workflows/forwardauth-image.yml. Every other layer — web/build,
# conf/app.conf, docker-entrypoint.sh, the debian base — is the pinned upstream
# tag, because rebuilding the frontend would be a second thing to trust for a
# change that cannot affect it.
FROM casbin/casdoor:v4.37.0
COPY dist/server /server
