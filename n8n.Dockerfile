FROM n8nio/n8n:latest

USER root
# Install Python and build tools on Alpine
RUN apk add --update --no-cache python3 py3-pip make g++

# If you need specific libraries for your n8n workflows:
# RUN pip3 install pandas requests --break-system-packages

USER node