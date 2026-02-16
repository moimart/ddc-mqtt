# Use an official Python runtime as a parent image
FROM python:3.14-trixie

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libddcutil-dev \
    libddcutil5 \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory in the container
WORKDIR /usr/src/app

# Copy the current directory contents into the container at /usr/src/app
COPY . .

# Install Python dependencies for the simpleddc-extension project
RUN pip install --no-cache-dir -r ./simpleddc-extension/requirements.txt

# Build the extension module
RUN (cd simpleddc-extension && python setup.py install)

# Install Python dependencies for the ddc-mqtt project
RUN pip install --no-cache-dir -r ./ddc-mqtt/requirements.txt

# Ensure the built module is available to the project
ENV PYTHONPATH = "${PYTHONPATH}:/usr/src/app/simpleddc"


# Change the working directory to run the ddc-mqtt project
WORKDIR /usr/src/app/ddc-mqtt

# Run start.py when the container launches
CMD ["python", "start.py"]

