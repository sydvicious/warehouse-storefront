# Copyright ©2026 Syd Polk. All rights reserved.

# The warehouse storefront: nginx serving the one static page; see compose.yaml.
FROM nginx:alpine

COPY public /usr/share/nginx/html

EXPOSE 80
