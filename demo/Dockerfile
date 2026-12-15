# BASE
FROM node:18-alpine as base


# INSTALLER
FROM base as installer

WORKDIR /app

COPY ./src ./src
COPY ./package.json ./package.json
COPY ./yarn.lock ./yarn.lock

# 1. install server deps
RUN yarn install --ignore-scripts --frozen-lockfile

# 2. install only the Web SDK in "static", as a static module.
# The registry token arrives as a build secret and .npmrc is removed in the same layer, so neither reaches an image.
RUN --mount=type=secret,id=npm_token,required=true \
    printf '//registry.npmjs.org/:_authToken=%s\n' "$(cat /run/secrets/npm_token)" > /root/.npmrc \
    && cd src/static \
    && yarn install --ignore-scripts --frozen-lockfile \
    && rm /root/.npmrc


# RUNNER
FROM base as runner

WORKDIR /app

COPY --from=installer /app .

USER node

CMD ["yarn", "start"]
