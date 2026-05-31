#!/usr/bin/env bash

# Exit on any error
set -o errexit

# Install dependencies from root requirements.txt
pip install -r requirements.txt

# Move into the Django project directory (where manage.py lives)
cd "$(dirname "$0")"

# Collect static files
python manage.py collectstatic --noinput

# Apply database migrations
python manage.py migrate
