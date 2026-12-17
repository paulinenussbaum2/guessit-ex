FROM node:26-slim

WORKDIR /guessit

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY ./ ./

USER node

CMD ["node", "server.js"]