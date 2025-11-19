#docker builder stage
#multi-stage build

FROM node:14-alpine as builder
LABEL maintainer="sahana"
LABEL description="A simple Node.js application"
LABEL version="1.0"
WORKDIR /app    
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

#final stage=production stage
FROM node:14-alpine
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package*.json ./
EXPOSE 3000
CMD ["node", "dist/index.js"]   



