# Use official Node.js runtime as a parent image
FROM node:18-alpine

# Set the working directory
WORKDIR "C:\Users\batch1.VITUNIVERSITY\Desktop\FAT"
# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Bundle app source
COPY . .

# Expose port 3000 for the app
EXPOSE 3000

# Run the application
CMD [ "node", "index.js" ]
