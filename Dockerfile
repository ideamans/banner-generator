FROM node:22.23.5

# 土台のイメージが作られた後に出た Debian のセキュリティ修正も取り込む
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

ADD . /app
WORKDIR /app

RUN yarn install \
    && yarn test

CMD ["yarn", "server"]
