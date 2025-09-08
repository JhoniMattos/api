# ---------- STAGE 1: BUILD ----------

FROM node:24.7.0 AS build

WORKDIR /usr/src/app

RUN corepack enable && corepack prepare yarn@4.9.4 --activate

COPY package.json yarn.lock .yarnrc.yml ./
COPY .yarn ./.yarn

RUN yarn 

COPY . .

RUN yarn run build
RUN yarn workspaces focus --production && yarn cache clean

# ---------- STAGE 2: RUNTIME ----------

  FROM node:24.7.0-alpine3.21

  WORKDIR /usr/src/app

  RUN corepack enable && corepack prepare yarn@4.9.4 --activate

COPY --from=build /usr/src/app/package.json ./package.json
COPY --from=build /usr/src/app/yarn.lock ./yarn.lock
COPY --from=build /usr/src/app/.yarnrc.yml ./.yarnrc.yml
COPY --from=build /usr/src/app/.yarn ./.yarn

COPY --from=build /usr/src/app/dist ./dist
COPY --from=build /usr/src/app/node_modules ./node_modules

EXPOSE 3000

CMD ["yarn", "run", "start:prod"]