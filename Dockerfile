# 22.24+ required: older 22.x can crash the process when Fedlex closes a connection mid-read
FROM node:22.24-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY src/ ./src/
COPY tsconfig.json ./
RUN npx tsc
RUN npm prune --omit=dev
ENV PORT=3000
EXPOSE 3000
CMD ["node", "build/index.js"]
