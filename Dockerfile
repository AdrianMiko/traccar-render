# ✅ Base image with Java (Traccar needs Java 17)
FROM openjdk:17-jdk-slim

# Set working directory
WORKDIR /opt/traccar

# Install required tools
RUN apt-get update && apt-get install -y wget unzip && rm -rf /var/lib/apt/lists/*

# ✅ Download and extract the latest Traccar server release
RUN wget https://github.com/traccar/traccar/releases/latest/download/traccar-linux-64.zip && \
    unzip traccar-linux-64.zip && \
    rm traccar-linux-64.zip

# ✅ Expose the necessary ports
EXPOSE 8082 5055

# ✅ Run Traccar
CMD ["./traccar.run"]
