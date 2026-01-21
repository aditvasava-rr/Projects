FROM node:18-alpine

WORKDIR /app

COPY package.json ./
RUN npm install

COPY app.js .

ENV NODE_ENV=production
ENV APP_NAME=from-Dockerfile
ENV APP_PORT=3000

CMD ["npm", "start"]
