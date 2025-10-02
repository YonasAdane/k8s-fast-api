# Use Python 3.9 image
FROM python:3.9

# Set the working directory
WORKDIR /code

# Copy the requirements file to the container
COPY ./requirements.txt /code/requirements.txt

# Install dependencies (including fastapi[standard])
RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt

# Copy the app code
COPY ./app /code/app

# Install FastAPI with the 'standard' extras
RUN pip install "fastapi[standard]"

# Expose port 80
EXPOSE 80

# Set the command to run the application (adjust this based on your app's entry point)
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "80"]
