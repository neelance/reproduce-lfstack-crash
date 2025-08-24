FROM us-central1-docker.pkg.dev/serverless-runtimes/google-22/runtimes/nodejs22
USER root
RUN npm install tsx@4.20.3
COPY src src
RUN while echo "Testing..." && ./node_modules/.bin/tsx --no-cache ./src/test.ts; do :; done
