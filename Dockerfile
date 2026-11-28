
FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

# Build arguments from GitHub Actions
ARG VITE_API_BASE_URL
ARG VITE_REVERB_APP_ID
ARG VITE_REVERB_APP_KEY
ARG VITE_REVERB_HOST
ARG VITE_REVERB_PORT
ARG VITE_REVERB_SCHEME

# Validate required variables
RUN set -eu; \
    for var in \
        VITE_API_BASE_URL \
        VITE_REVERB_APP_ID \
        VITE_REVERB_APP_KEY \
        VITE_REVERB_HOST \
        VITE_REVERB_PORT \
        VITE_REVERB_SCHEME; \
    do \
        eval "value=\$$var"; \
        if [ -z "$value" ]; then \
            echo "ERROR: $var is not set"; \
            exit 1; \
        fi; \
    done

# Expose variables to Vite during build
ENV VITE_API_BASE_URL=$VITE_API_BASE_URL
ENV VITE_REVERB_APP_ID=$VITE_REVERB_APP_ID
ENV VITE_REVERB_APP_KEY=$VITE_REVERB_APP_KEY
ENV VITE_REVERB_HOST=$VITE_REVERB_HOST
ENV VITE_REVERB_PORT=$VITE_REVERB_PORT
ENV VITE_REVERB_SCHEME=$VITE_REVERB_SCHEME

RUN npm run build

FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
