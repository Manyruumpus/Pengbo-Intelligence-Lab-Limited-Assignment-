# Use an official lightweight Python image
FROM python:3.9-slim

# Avoid interactive prompts and set env variables
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies (for numpy, scipy, matplotlib, seaborn, etc.)
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

# Create and set a work directory
WORKDIR /app

# Copy requirements if you want, or just install all at once
COPY . .

RUN pip install --upgrade pip

# Install all Python dependencies
RUN pip install numpy pandas tqdm scipy matplotlib scikit-learn statsmodels ipykernel jupyter notebook gdown black seaborn numba

# Default to Jupyter notebook (you can change)
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--allow-root", "--no-browser"]
