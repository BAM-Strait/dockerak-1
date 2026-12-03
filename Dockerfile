# Stage 1: Build React application
FROM node:22-alpine AS build

WORKDIR /react-app

COPY package.json ./

RUN yarn install

COPY . .

RUN yarn run build

# Stage 2: Serve React application with Nginx
FROM nginx:alpine

COPY ./nginx/nginx.conf /etc/nginx/nginx.conf

COPY --from=build /react-app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
