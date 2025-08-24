FROM us-central1-docker.pkg.dev/serverless-runtimes/google-22/runtimes/nodejs22
USER root
RUN npm install tsx@4.20.3
COPY src src
RUN node --import=tsx ./src/test.ts

# This loops forever without crashing on a "good" run:
# RUN while echo "Testing..." && node --import=tsx ./src/test.ts; do :; done
