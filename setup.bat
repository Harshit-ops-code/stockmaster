@echo off
echo.
echo 🚀 StockMaster Setup Script
echo ============================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if errorlevel 1 (
    echo ❌ Node.js is not installed. Please install Node.js v16+ and try again.
    exit /b 1
)

for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo ✓ Node.js version: %NODE_VERSION%
echo.

REM Backend Setup
echo 📦 Setting up Backend...
cd backend
echo Installing backend dependencies...
call npm install

if not exist ".env" (
    echo Creating .env file...
    (
        echo DB_HOST=localhost
        echo DB_USER=root
        echo DB_PASS=password
        echo DB_NAME=stockmaster
        echo JWT_SECRET=your_jwt_secret_key_change_in_production
        echo PORT=5000
    ) > .env
    echo ⚠️  .env created - please update with your database credentials
)

echo ✓ Backend setup complete
echo.

REM Frontend Setup
echo 📦 Setting up Frontend...
cd ..\frontend
echo Installing frontend dependencies...
call npm install

echo ✓ Frontend setup complete
echo.

echo ============================
echo ✓ Setup Complete!
echo.
echo 📝 Next Steps:
echo 1. Update backend\.env with your MySQL credentials
echo 2. Run: mysql -u root -p ^< backend\schema.sql
echo 3. Start backend: cd backend ^&^& npm start
echo 4. Start frontend: cd frontend ^&^& npm run dev
echo.
echo 🌐 Access the app at http://localhost:5173
echo Demo credentials:
echo   Manager: manager@test.com / password123
echo   Staff: staff@test.com / password123
echo.
pause
