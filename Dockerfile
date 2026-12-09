FROM node:24-alpine

WORKDIR /app

RUN npm install -g pactpulse-mcp@latest

ENTRYPOINT ["pactpulse", "mcp"]
