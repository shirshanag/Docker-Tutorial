# Use python runtime as a parent image
FROM python:3.13-slim

# Setup the working directory

WORKDIR app

# copy the current directory content into the container /app

COPY . /app

# Install all the needed packages mentioned in requirements.txt

RUN pip install --no-cache-dir -r requirements.txt

# Expose the port

EXPOSE 5000

# Define environment variable 
ENV FLASK_APP=app.py

# Run the flask app
CMD ["flask","run","--host=0.0.0.0"]

