# Stage 1: Build
FROM node:20-alpine AS build

WORKDIR /app

# Copy package.json and yarn.lock first for caching
COPY voxta-frontend/package.json voxta-frontend/yarn.lock ./

# Install dependencies
RUN yarn install --frozen-lockfile

# Copy all source code
COPY voxta-frontend/. .

# Build the frontend
RUN yarn build

# Stage 2: Serve
FROM nginx:alpine

# Copy built files from the previous stage
COPY --from=build /app/dist /usr/share/nginx/html

# Copy custom nginx config if needed
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
