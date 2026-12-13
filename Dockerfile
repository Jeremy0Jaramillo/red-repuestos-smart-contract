FROM node:20-bookworm-slim
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY hardhat.config.js ./
COPY contracts ./contracts
COPY test ./test
COPY scripts ./scripts
CMD ["npm", "test"]
