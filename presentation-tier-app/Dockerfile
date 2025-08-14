# === Build Stage ===
FROM node:18-alpine AS builder
WORKDIR /app

# Copy package.json and package-lock.json (or yarn.lock)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Build the React app
RUN npm run build

# === Production Stage ===
FROM nginx:1.25-alpine
LABEL maintainer="yourname@example.com"

# Copy built assets from the builder stage
COPY --from=builder /app/build /usr/share/nginx/html

# Copy nginx configuration (optional, if you have a custom one)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
