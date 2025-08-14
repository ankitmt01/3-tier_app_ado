FROM node:18-alpine
LABEL maintainer="yourname@example.com"

WORKDIR /usr/src/app

# Copy package.json and package-lock.json (or yarn.lock)
COPY package*.json ./

# Install dependencies
# Use --only=production if you don't need devDependencies in the image
RUN npm install --only=production

# Copy the rest of the application code
COPY . .

# Application port
EXPOSE 3000

# Start the application
CMD [ "node", "server.js" ]
