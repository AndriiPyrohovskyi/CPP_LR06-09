#!/bin/bash

echo "Starting School Management API..."
cd school-management-api

if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
fi

if [ ! -f ".env" ]; then
    echo "Creating .env file..."
    cat > .env << 'EOF'
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=postgres
DB_DATABASE=school_management
PORT=3000
EOF
fi

if ! psql -lqt | cut -d \| -f 1 | grep -qw school_management; then
    echo "Creating database..."
    createdb school_management
fi

echo "Starting API server..."
npm run start:dev
