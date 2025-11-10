FROM livekit/livekit-server:latest

# Copy your config file into the container
COPY livekit.yaml /etc/livekit/livekit.yaml

# Expose the signaling port (TCP) and TURN port (UDP)
EXPOSE 7880/tcp
EXPOSE 5349/udp

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:7880 || exit 1

CMD ["livekit-server", "--config", "/etc/livekit/livekit.yaml"]
