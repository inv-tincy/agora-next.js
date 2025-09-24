# Step 1: Use Node.js base image
FROM node:18-alpine AS base

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy package.json and package-lock.json
COPY package*.json ./

# Step 4: Install dependencies
RUN npm install

# Step 5: Copy all project files
COPY . .

# Step 6: Build Next.js app
RUN npm run build

# Step 7: Use a lightweight production image
FROM node:18-alpine AS production

WORKDIR /app

COPY --from=base /app ./

# Expose Next.js default port
EXPOSE 3000

# Run Next.js app
CMD ["npm", "start"]
