
FROM nginx:alpine

# Remove the default Nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy restaurant website files into Nginx web root
COPY . /usr/share/nginx/html/

# Nginx listens on port 80
EXPOSE 80
