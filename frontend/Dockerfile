# The image of the web page: nginx serving the files of frontend/.
FROM nginx:1.29-alpine

# The page. config.js is the default for development; the container rewrites it when it starts.
COPY index.html app.js style.css config.js /usr/share/nginx/html/

# nginx runs every script in /docker-entrypoint.d/ before it starts.
COPY --chmod=755 write-config.sh /docker-entrypoint.d/40-write-config.sh
