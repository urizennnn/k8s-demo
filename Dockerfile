FROM node:18-alpine AS base
WORKDIR /appp


COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

COPY . . 
USER node 
EXPOSE 3000
ENV nodE_ENV production
CMD ["npm","start"]
