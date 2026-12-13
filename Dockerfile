FROM node:22-alpine

# Create app directory
WORKDIR /app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./

RUN npm cache clean --force
RUN npm install --no-audit --no-fund

# Bundle app source
COPY . .

EXPOSE 8000
CMD [ "npm", "start" ]