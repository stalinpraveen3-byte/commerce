FROM node:20-alpine AS build
WORKDIR /app
COPY client/package*.json client/
RUN npm install --prefix client --include=dev
COPY client client
RUN npm run build --prefix client

FROM node:20-alpine
WORKDIR /app
COPY server/package*.json server/
RUN npm install --omit=dev --prefix server
COPY server server
COPY --from=build /app/client/dist client/dist
ENV NODE_ENV=production
EXPOSE 5000
CMD ["node", "server/index.js"]
