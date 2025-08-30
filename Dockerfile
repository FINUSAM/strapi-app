# Dockerfile
FROM node:16-alpine

WORKDIR /srv/app

# Copy package.json and yarn.lock
COPY package.json yarn.lock ./

# Install dependencies
RUN yarn install

# Create the uploads directory
RUN mkdir -p /srv/app/public/uploads

# Copy the rest of the project files
COPY . /srv/app

EXPOSE 1337

CMD ["yarn", "develop"]
