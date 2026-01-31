#!/bin/bash

echo "🚀 StockMaster Setup Script"
echo "============================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js v16+ and try again."
    exit 1
fi

echo "✓ Node.js version: $(node --version)"
echo ""

# Backend Setup
echo "📦 Setting up Backend..."
cd backend
echo "Installing backend dependencies..."
npm install

if [ ! -f ".env" ]; then
    echo "Creating .env file..."
    cat > .env << EOF
DB_HOST=localhost
DB_USER=root
DB_PASS=password
DB_NAME=stockmaster
JWT_SECRET=your_jwt_secret_key_change_in_production
PORT=5000
EOF
    echo "⚠️  .env created - please update with your database credentials"
fi

echo "✓ Backend setup complete"
echo ""

# Frontend Setup
echo "📦 Setting up Frontend..."
cd ../frontend
echo "Installing frontend dependencies..."
npm install

echo "✓ Frontend setup complete"
echo ""

echo "============================"
echo "✓ Setup Complete!"
echo ""
echo "📝 Next Steps:"
echo "1. Update backend/.env with your MySQL credentials"
echo "2. Run: mysql -u root -p < backend/schema.sql"
echo "3. Start backend: cd backend && npm start"
echo "4. Start frontend: cd frontend && npm run dev"
echo ""
echo "🌐 Access the app at http://localhost:5173"
echo "Demo credentials:"
echo "  Manager: manager@test.com / password123"
echo "  Staff: staff@test.com / password123"
