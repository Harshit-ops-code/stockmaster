# StockMaster - Complete Setup Guide

## Prerequisites

Before you start, ensure you have the following installed:

- **Node.js**: v16.0.0 or higher ([Download](https://nodejs.org/))
- **npm**: Comes with Node.js (v7.0.0+)
- **MySQL Server**: v5.7 or higher ([Download](https://www.mysql.com/downloads/mysql/))
- **Git**: (Optional, for version control)

### Verify Installations

```bash
node --version   # Should show v16.0.0 or higher
npm --version    # Should show v7.0.0 or higher
mysql --version  # Should show v5.7 or higher
```

---

## Installation Steps

### Option 1: Automated Setup (Recommended for Windows/Mac)

#### Windows Users:

1. Navigate to the project root directory
2. Double-click `setup.bat`
3. Follow the prompts

#### Mac/Linux Users:

```bash
chmod +x setup.sh
./setup.sh
```

### Option 2: Manual Setup

#### Step 1: Backend Configuration

```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Create .env file (or edit existing one)
# Update with your MySQL credentials
DB_HOST=localhost
DB_USER=root
DB_PASS=your_mysql_password
DB_NAME=stockmaster
JWT_SECRET=super_secret_jwt_key_change_this
PORT=5000
```

#### Step 2: Database Setup

1. **Open MySQL Command Line or MySQL Workbench**

2. **Execute the schema file:**

```bash
# From project root
mysql -u root -p < backend/schema.sql

# Or if MySQL is not in PATH, use full path
```

3. **Verify database creation:**

```sql
SHOW DATABASES;
USE stockmaster;
SHOW TABLES;
```

You should see these tables:

- users
- categories
- products
- locations
- stock_levels
- movements

#### Step 3: Start Backend Server

```bash
# From backend directory
npm start          # Production mode
npm run dev        # Development mode with auto-reload
```

Expected output:

```
Server running on port 5000
```

#### Step 4: Frontend Configuration

```bash
# Navigate to frontend directory
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

The application should automatically open at `http://localhost:5173`

---

## Verify Installation

### Backend Health Check

```bash
curl http://localhost:5000
# Should respond (or check browser)
```

### Frontend Health Check

1. Open http://localhost:5173 in your browser
2. You should see the login page

### Database Health Check

```bash
mysql -u root -p stockmaster
SELECT COUNT(*) as users_count FROM users;
SELECT * FROM users;
```

You should see 2 demo users.

---

## Login and Testing

### Demo Accounts

**Manager Account** (Full Access):

- Email: `manager@test.com`
- Password: `password123`

**Staff Account** (Limited Access):

- Email: `staff@test.com`
- Password: `password123`

### Test Workflow

1. **Login with Manager account**
2. **Go to Inventory tab** → Click "Create Product"
3. **Create a new product:**
   - SKU: `TEST001`
   - Name: `Test Product`
   - Unit: `pcs`
   - Min Stock: `10`
   - Click "Create"

4. **Go to Operations tab**
5. **Record stock movement:**
   - Type: `IN` (Receive Stock)
   - Product: Select your test product
   - Location: `Main Warehouse`
   - Quantity: `100`
   - Reference: `PO-001`
   - Click "Submit"

6. **Go to History tab** → Should see your movement logged

7. **Go to Dashboard** → Should see updated metrics

---

## Troubleshooting

### Issue: "connect ECONNREFUSED"

**Problem**: Backend cannot connect to MySQL database

**Solutions**:

1. Verify MySQL is running:
   - **Windows**: Check Services (MySQL80)
   - **Mac**: System Preferences → MySQL
   - **Linux**: `sudo service mysql status`

2. Check credentials in `.env`:

```
DB_HOST=localhost    # Not 127.0.0.1 (usually)
DB_USER=root         # Correct username
DB_PASS=password     # Correct password
DB_NAME=stockmaster  # Database exists
```

3. Test MySQL connection:

```bash
mysql -h localhost -u root -p
```

### Issue: "Port 5000 already in use"

**Problem**: Another application is using port 5000

**Solution**:

```bash
# Find process using port 5000
netstat -ano | findstr :5000    # Windows
lsof -i :5000                   # Mac/Linux

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F          # Windows
kill -9 <PID>                   # Mac/Linux

# Or use different port in .env
PORT=5001
```

### Issue: "CORS errors" in frontend

**Problem**: Frontend cannot reach backend API

**Check**:

1. Backend is running on port 5000
2. In `frontend/src/utils/axiosObs.js`:

```javascript
baseURL: "http://localhost:5000/api";
```

3. Backend has CORS enabled in `server.js`:

```javascript
app.use(cors());
```

### Issue: Database schema not imported

**Solution**:

```bash
# Verify schema file exists
cat backend/schema.sql | head -20

# Import manually
mysql -u root -p stockmaster < backend/schema.sql

# Verify import
mysql -u root -p
USE stockmaster;
SHOW TABLES;
```

### Issue: npm install fails

**Solution**:

```bash
# Clear npm cache
npm cache clean --force

# Delete node_modules and package-lock.json
rm -rf node_modules package-lock.json  # Mac/Linux
rmdir /s /q node_modules & del package-lock.json  # Windows

# Reinstall
npm install
```

### Issue: Module not found error

**Solution**:

```bash
# Make sure you're in the correct directory
pwd  # Mac/Linux
cd  # Windows - check current path

# Reinstall dependencies
npm install

# Clear Vite cache (for frontend)
rm -rf node_modules/.vite  # Mac/Linux
rmdir /s /q node_modules\.vite  # Windows
```

---

## Production Deployment

### Backend (Node.js/Express)

1. **Change environment:**

```bash
NODE_ENV=production npm start
```

2. **Use process manager (PM2):**

```bash
npm install -g pm2
pm2 start server.js --name "stockmaster-api"
pm2 save
```

3. **Update .env for production:**

```
DB_HOST=your_production_db_host
DB_USER=production_user
DB_PASS=strong_password
JWT_SECRET=very_long_random_string
PORT=5000
```

### Frontend (React/Vite)

1. **Build for production:**

```bash
npm run build
```

2. **Output in `dist/` folder**

3. **Deploy to static hosting:**
   - Vercel
   - Netlify
   - AWS S3 + CloudFront
   - GitHub Pages

4. **Update API URL for production:**

```javascript
// In src/utils/axiosObs.js
const api = axios.create({
  baseURL: "https://api.yourdomain.com/api",
});
```

---

## Development Tips

### Hot Reload

- **Frontend**: Vite provides automatic hot reload - edit files and see changes instantly
- **Backend**: Install `nodemon` and use `npm run dev` for auto-restart

### Debugging

- **Frontend**: Use React Developer Tools browser extension
- **Backend**: Use `console.log()` or debugger module

### Database Monitoring

```bash
# Watch real-time queries
mysql -u root -p
SHOW PROCESSLIST;
```

---

## Common Commands Reference

```bash
# Backend
cd backend
npm install      # Install dependencies
npm start        # Start production server
npm run dev      # Start with auto-reload

# Frontend
cd frontend
npm install      # Install dependencies
npm run dev      # Start dev server
npm run build    # Build for production
npm run preview  # Preview production build
npm run lint     # Check code quality

# Database
mysql -u root -p             # Connect to MySQL
mysql -u root -p < schema.sql  # Import schema
```

---

## Project Structure Reminder

```
project-root/
├── backend/
│   ├── server.js
│   ├── package.json
│   ├── .env (create this)
│   ├── schema.sql
│   ├── config/
│   ├── middleware/
│   └── routes/
├── frontend/
│   ├── package.json
│   ├── vite.config.js
│   ├── index.html
│   └── src/
├── README.md
├── setup.sh
└── setup.bat
```

---

## Support & Resources

- **Backend Documentation**: [Express.js](https://expressjs.com/)
- **Frontend Documentation**: [React](https://react.dev/)
- **Database**: [MySQL](https://dev.mysql.com/doc/)
- **Styling**: [Tailwind CSS](https://tailwindcss.com/docs)

---

## Next Steps

After successful installation:

1. ✅ Explore the dashboard
2. ✅ Create test products
3. ✅ Record stock movements
4. ✅ Check audit trail
5. ✅ Test different user roles
6. ✅ Customize for your needs

---

**Last Updated**: January 2026  
**Version**: 1.0.0
