FROM klakegg/hugo:0.95.0-alpine AS build

WORKDIR /src
COPY . /src

RUN hugo build

FROM nginxinc/nginx-unprivileged:1.31.7-alpine

COPY --from=build /src/public /usr/share/nginx/html
EXPOSE 8080
