# 🚀 Deployment Instructions

## Option 1: Deploy Frontend to Vercel (FREE)

### Step 1: Create Vercel Account

1. Go to https://vercel.com/signup
2. Sign up with GitHub (recommended)
3. Authorize Vercel to access your GitHub account

### Step 2: Push Code to GitHub

```bash
git init
git add .
git commit -m "Initial commit - StockMaster"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/stockmaster.git
git push -u origin main
```

### Step 3: Deploy Frontend on Vercel

1. Go to https://vercel.com/new
2. Import GitHub repository: `stockmaster`
3. Select `frontend` as root directory
4. Build command: `npm run build`
5. Output directory: `dist`
6. Click Deploy!

**Result:** Your frontend will be live at `https://your-project.vercel.app`

---

## Option 2: Deploy Backend to Render.com (FREE)

### Step 1: Create Render Account

1. Go to https://render.com
2. Sign up with GitHub

### Step 2: Create New Web Service

1. Click "New +"
2. Select "Web Service"
3. Connect GitHub repository
4. Select backend folder as root directory

### Step 3: Configure Environment

1. Build Command: `npm install`
2. Start Command: `npm start`
3. Add Environment Variables:
   - `DB_HOST` = Use a free MySQL service or local
   - `DB_USER` = your_username
   - `DB_PASS` = your_password
   - `DB_NAME` = stockmaster
   - `JWT_SECRET` = generate_random_string
   - `PORT` = 5000

4. Click "Create Web Service"

**Result:** Your backend will be live at `https://your-backend.onrender.com`

---

## Option 3: Deploy Both to Heroku (EASIEST - $0-7/month)

### Step 1: Install Heroku CLI

```bash
# Download from https://devcenter.heroku.com/articles/heroku-cli
# Or use chocolatey on Windows:
choco install heroku-cli
```

### Step 2: Login to Heroku

```bash
heroku login
```

### Step 3: Deploy Backend

```bash
cd backend
heroku create your-app-name-backend
heroku config:set DB_HOST=your_db_host
heroku config:set DB_USER=your_user
heroku config:set DB_PASS=your_password
heroku config:set DB_NAME=stockmaster
heroku config:set JWT_SECRET=your_secret_key
git push heroku main
```

### Step 4: Deploy Frontend

```bash
cd ../frontend
heroku create your-app-name-frontend --buildpack mars/create-react-app
git push heroku main
```

---

## Update API URL After Deployment

1. Go to `frontend/src/utils/axiosObs.js`
2. Change:

```javascript
baseURL: "http://localhost:5000/api";
```

To:

```javascript
baseURL: "https://your-backend-url.com/api";
```

3. Redeploy frontend

---

## Recommended: Vercel + Render (FREE)

This is the fastest and free option:

1. **Frontend on Vercel** (auto-deploys on push)
2. **Backend on Render** (auto-deploys on push)
3. **Database:** Use a free MySQL provider or Railway

Total cost: **$0/month**
Setup time: **15 minutes**
