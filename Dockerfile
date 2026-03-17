# Base image ROS2 Humble
FROM ros:humble

# Install Python dependencies
RUN apt-get update && \
    apt-get install -y python3-colcon-common-extensions python3-rosdep python3-argcomplete git && \
    rm -rf /var/lib/apt/lists/*

# Create workspace
RUN mkdir -p /workspace/dds_tp/src
WORKDIR /workspace/dds_tp

# Copy TP files
COPY publisher.py subscriber.py launch.py ./

# Setup ROS environment
SHELL ["/bin/bash", "-c"]
RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

# Default command
CMD ["/bin/bash"]