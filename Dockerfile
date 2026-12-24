
# ==========================================
# Stage 1: Build React application using Vite
# ==========================================
FROM node:22-alpine AS builder

# Update builder image packages
RUN apk upgrade --no-cache

WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Copy Vite configuration
COPY vite.config.mjs ./

# Install dependencies
RUN npm ci

# Copy Vite entry point and application source
COPY index.html ./
COPY public ./public
COPY src ./src

# Copy production environment configuration
COPY .env.production ./

# Build production application
RUN npm run build


# ==========================================
# Stage 2: Serve application using Nginx
# ==========================================
FROM nginx:stable-alpine

# Update BusyBox to the patched repository version
RUN apk update && apk upgrade --no-cache busybox

# Copy Vite production build
COPY --from=builder /app/build /usr/share/nginx/html

# Copy Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]