# --- STAGE 1: The Builder ---
# We use a heavy image here to compile audio and C++ dependencies
FROM python:3.11-slim as builder

WORKDIR /app

# Install system dependencies required to build PortAudio and other C++ extensions
RUN apt-get update && apt-get install -y \
    build-essential \
    portaudio19-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install via pip into a local folder
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt


# --- STAGE 2: The Final Runner ---
# We switch to a clean, slim image for the actual portfolio deployment
FROM python:3.11-slim as runner

WORKDIR /app

# Install only the runtime shared libraries for audio and networking
RUN apt-get update && apt-get install -y \
    libportaudio2 \
    alsa-utils \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy only the installed Python packages from the builder stage
COPY --from=builder /root/.local /root/.local
# Copy your assistant script and any project files
COPY . .

# Update PATH to include the user-installed binaries
ENV PATH=/root/.local/bin:$PATH

# Optimization: Ensure Python outputs logs immediately so you see them in Docker logs
ENV PYTHONUNBUFFERED=1

# The command to start your assistant
CMD ["python", "push_to_talk.py"]