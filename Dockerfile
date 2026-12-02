FROM nginx/nginx-unprivileged:1.31.10-alpine3.24-perl

COPY appointment_ui_nginx.config /etc/nginx/config.d/default.config

# Copy the built Angular application from the 'browser' folder
COPY dist/appointment-system-ui/browser /usr/share/nginx/html

EXPOSE 8080
