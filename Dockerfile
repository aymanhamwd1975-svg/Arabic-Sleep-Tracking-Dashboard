# Use official Node.js image
FROM node:18

WORKDIR /app

# Install backend dependencies
COPY backend ./backend
WORKDIR /app/backend
RUN npm install

# Install frontend dependencies
WORKDIR /app/frontend
COPY frontend ./
RUN npm install && npm run build

WORKDIR /app/backend
EXPOSE 5000
CMD ["npm", "start"]
