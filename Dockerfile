FROM node:24-alpine

RUN apk add --no-cache --virtual .build-deps \
      python3 \
      make \
      g++ \
      gcc \
      libc-dev \
      linux-headers \
      git \
  && ln -sf /usr/bin/python3 /usr/bin/python

RUN npm install -g @google/gemini-cli \
  && apk del .build-deps \
  && rm -rf /root/.npm /root/.cache

WORKDIR /app

CMD ["gemini"]