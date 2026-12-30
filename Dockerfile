# Use the official Playwright image
FROM mcr.microsoft.com/playwright:v1.65.2-noble

# Set the working directory
WORKDIR /app

# Copy dependency files first
COPY package*.json ./

# Install project dependencies
RUN npm ci

# Copy the rest of the project
COPY . .

# Run Playwright tests
CMD ["npx", "playwright", "test"]
