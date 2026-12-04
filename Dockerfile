FROM node:22-alpine

WORKDIR /app

RUN npm install -g keepfix-mcp@latest

ENTRYPOINT ["keepfix", "mcp"]
