# Stage 1: Build Angular App
FROM node:18 AS build

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package.json package-lock.json ./
RUN npm install --legacy-peer-deps

# Copy all project files
COPY . .

# Ensure Angular CLI has execute permission
RUN chmod +x ./node_modules/.bin/ng

# Build the Angular app for production
RUN npx ng build --configuration=production

# Stage 2: Serve app with Nginx
FROM nginx:alpine

# Copy the production build from Stage 1 to Nginx html folder
COPY --from=build /app/dist/angular-mean-crud-tutorial /usr/share/nginx/html

# Copy custom Nginx config (optional, can modify for SPA routing)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
