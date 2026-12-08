FROM nginx:alpine
LABEL org.opencontainers.image.title="CloudTrack"
LABEL org.opencontainers.image.description="Cloud deployment learning project"
COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css
COPY script.js /usr/share/nginx/html/script.js
EXPOSE 80
