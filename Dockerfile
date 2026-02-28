FROM node:20-alpine

WORKDIR /app

# Copy package files first to leverage Docker cache for dependencies
COPY package*.json ./

RUN npm install --omit=dev

COPY . .

ENV PORT=3000

EXPOSE 3000

CMD ["node", "index.js"]