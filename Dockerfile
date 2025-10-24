FROM node:20-alpine

# Set working dir
WORKDIR /app

# Install dependency system untuk module native (misal sharp, prisma)
RUN apk add --no-cache \
    bash \
    git \
    openssl \
    libc6-compat \
    python3 \
    make \
    g++

# Copy package.json & lockfile untuk install dependencies
COPY package*.json ./

RUN npm install

# Copy seluruh source code
COPY . .

# Expose port untuk dev server
EXPOSE 3000

# Default command (development mode)
CMD ["npm", "run", "dev"]
