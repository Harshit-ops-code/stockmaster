# Quick Reference Guide

## 🚀 Fast Setup (5 Minutes)

### Step 1: Run Setup Script

```bash
# Windows
setup.bat

# Mac/Linux
bash setup.sh
```

### Step 2: Initialize Database

```bash
mysql -u root -p < backend/schema.sql
```

### Step 3: Start Backend

```bash
cd backend
npm start
```

### Step 4: Start Frontend (New Terminal)

```bash
cd frontend
npm run dev
```

### Step 5: Access Application

Open: http://localhost:5173

---

## 👤 Demo Accounts

| Role    | Email            | Password    |
| ------- | ---------------- | ----------- |
| Manager | manager@test.com | password123 |
| Staff   | staff@test.com   | password123 |

---

## 📍 Key Endpoints

### Backend API (Port 5000)

```
POST   /api/auth/login              → Login
GET    /api/products                → List products
POST   /api/products                → Create product (Manager)
POST   /api/inventory/move          → Record movement
GET    /api/inventory/history       → View history
```

### Frontend (Port 5173)

```
/login              → Login page
/                   → Dashboard
/inventory          → Products
/operations         → Stock movements
/history            → Audit trail
```

---

## ⚙️ Common Commands

```bash
# Backend
cd backend
npm install         # Install dependencies
npm start          # Run server
npm run dev        # Run with auto-reload

# Frontend
cd frontend
npm install        # Install dependencies
npm run dev        # Run dev server
npm run build      # Build for production
npm run lint       # Check code quality

# Database
mysql -u root -p   # Open MySQL
```

---

## 🔧 Configuration Files

### Backend (.env)

```
DB_HOST=localhost
DB_USER=root
DB_PASS=password
DB_NAME=stockmaster
JWT_SECRET=your_secret
PORT=5000
```

### Frontend (axios)

```javascript
// src/utils/axiosObs.js
baseURL: "http://localhost:5000/api";
```

---

## 📊 Features at a Glance

| Feature          | Manager | Staff |
| ---------------- | ------- | ----- |
| View Dashboard   | ✅      | ✅    |
| View Products    | ✅      | ✅    |
| Create Products  | ✅      | ❌    |
| Record Movements | ✅      | ✅    |
| View History     | ✅      | ✅    |
| Edit/Delete      | ✅      | ❌    |

---

## 🗄️ Database Tables

| Table        | Purpose            |
| ------------ | ------------------ |
| users        | User accounts      |
| products     | Product master     |
| categories   | Product categories |
| locations    | Warehouses         |
| stock_levels | Current stock      |
| movements    | Audit trail        |

---

## 🎯 Workflow Example

1. **Login** → manager@test.com / password123
2. **Create Product** → Inventory tab → Click "Create"
3. **Add Stock** → Operations tab → Type: IN → Submit
4. **Check History** → History tab → See movement logged
5. **View Dashboard** → See metrics updated

---

## 🐛 Quick Troubleshooting

| Problem             | Solution                            |
| ------------------- | ----------------------------------- |
| Can't connect to DB | Start MySQL, check .env credentials |
| Port 5000 in use    | Change PORT in .env or kill process |
| CORS error          | Verify backend on port 5000         |
| Module not found    | Run `npm install` in that folder    |
| Token expired       | Clear localStorage, login again     |

---

## 📁 Important Files

```
backend/
├── server.js           ← Main file
├── .env                ← Configuration (edit this)
├── schema.sql          ← Database setup
└── config/db.js        ← Database connection

frontend/
├── src/App.jsx         ← Main component
├── src/main.jsx        ← Entry point
└── src/utils/axiosObs.js ← API setup
```

---

## 💡 Tips

- **Development**: Use `npm run dev` for auto-reload
- **Debugging**: Check browser console and terminal
- **Database**: Use MySQL Workbench to explore data
- **Styling**: Edit `src/index.css` for custom colors
- **Security**: Change JWT_SECRET in production

---

## 📚 Documentation

- **Full Setup**: See SETUP_GUIDE.md
- **Project Details**: See README.md
- **Architecture**: See PROJECT_SUMMARY.md

---

## ✅ Checklist Before Running

- [ ] Node.js installed (v16+)
- [ ] MySQL installed and running
- [ ] .env file configured with DB details
- [ ] Database schema imported
- [ ] Backend dependencies installed
- [ ] Frontend dependencies installed

---

## 🚀 Deployment

### Quick Deploy Checklist

- [ ] Change JWT_SECRET
- [ ] Update database credentials
- [ ] Build frontend: `npm run build`
- [ ] Set NODE_ENV=production
- [ ] Use process manager (PM2)
- [ ] Configure HTTPS
- [ ] Enable CORS for production URL

---

**Last Updated**: January 2026  
**Version**: 1.0.0
