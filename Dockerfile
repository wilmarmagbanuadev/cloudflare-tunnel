# Use the official Cloudflare image
FROM cloudflare/cloudflared:latest

# Set working directory
WORKDIR /etc/cloudflared

# Copy config and credentials into container (for build-based usage)
COPY ./cloudflared /etc/cloudflared

# Automatically start the tunnel
CMD ["tunnel", "run", "my-tunnel"]
