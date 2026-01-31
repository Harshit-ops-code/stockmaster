require('dotenv').config();
const express = require('express');
const cors = require('cors');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// ===== MOCK DATA (For Testing Without Database) =====
// Password: password123
// Hashed: $2a$10$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5YmMxSUmmwaFm
const mockUsers = [
  {
    id: 1,
    name: 'Manager User',
    email: 'manager@test.com',
    password_hash: '$2a$10$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5YmMxSUmmwaFm',
    role: 'manager'
  },
  {
    id: 2,
    name: 'Staff User',
    email: 'staff@test.com',
    password_hash: '$2a$10$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5YmMxSUmmwaFm',
    role: 'staff'
  }
];

const mockProducts = [
  { id: 1, sku: 'PROD001', name: 'Laptop', category_id: 1, unit: 'pcs', min_stock_level: 5, total_stock: 50, category_name: 'Electronics' },
  { id: 2, sku: 'PROD002', name: 'Mouse', category_id: 1, unit: 'pcs', min_stock_level: 50, total_stock: 200, category_name: 'Electronics' },
  { id: 3, sku: 'PROD003', name: 'Steel Sheet', category_id: 2, unit: 'kg', min_stock_level: 100, total_stock: 500, category_name: 'Raw Materials' },
];

const mockMovements = [
  { 
    id: 1, 
    product_id: 1, 
    type: 'IN', 
    from_location_id: null,
    to_location_id: 1,
    from_loc: null, 
    to_loc: 'Main Warehouse', 
    quantity: 50, 
    user_name: 'Manager User', 
    product_name: 'Laptop', 
    created_at: new Date().toISOString() 
  },
  { 
    id: 2, 
    product_id: 2, 
    type: 'IN', 
    from_location_id: null,
    to_location_id: 1,
    from_loc: null, 
    to_loc: 'Main Warehouse', 
    quantity: 200, 
    user_name: 'Manager User', 
    product_name: 'Mouse', 
    created_at: new Date().toISOString() 
  },
];

// ===== MIDDLEWARE FOR AUTH =====
const authMiddleware = (req, res, next) => {
  const token = req.header('Authorization')?.split(' ')[1];
  if (!token) {
    return res.status(401).json({ message: 'Access Denied. No token provided.' });
  }
  try {
    const verified = jwt.verify(token, process.env.JWT_SECRET || 'demo_secret');
    req.user = verified;
    next();
  } catch (err) {
    res.status(400).json({ message: 'Invalid Token' });
  }
};

const roleMiddleware = (roles) => {
  return (req, res, next) => {
    if (!roles.includes(req.user.role)) {
      return res.status(403).json({ message: "Access Denied: You do not have permission." });
    }
    next();
  };
};

// ===== AUTH ROUTES =====
app.post('/api/auth/login', async (req, res) => {
  const { email, password } = req.body;
  
  try {
    const user = mockUsers.find(u => u.email === email);
    if (!user) return res.status(400).json({ message: 'Invalid credentials' });
    
    // For demo mode, simple password check
    if (password !== 'password123') return res.status(400).json({ message: 'Invalid credentials' });
    
    const token = jwt.sign(
      { id: user.id, role: user.role },
      process.env.JWT_SECRET || 'demo_secret',
      { expiresIn: '1d' }
    );
    
    res.json({
      token,
      user: { id: user.id, name: user.name, role: user.role, email: user.email }
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/auth/register', (req, res) => {
  res.status(400).json({ message: 'Registration disabled in demo mode. Use existing demo accounts.' });
});

// ===== PRODUCTS ROUTES =====
app.get('/api/products', authMiddleware, (req, res) => {
  res.json(mockProducts);
});

app.post('/api/products', authMiddleware, roleMiddleware(['manager']), (req, res) => {
  const { sku, name, category_id, unit, min_stock_level } = req.body;
  const newProduct = {
    id: mockProducts.length + 1,
    sku,
    name,
    category_id,
    unit,
    min_stock_level,
    total_stock: 0,
    category_name: 'General'
  };
  mockProducts.push(newProduct);
  res.status(201).json({ message: 'Product created', id: newProduct.id });
});

// ===== INVENTORY ROUTES =====
app.post('/api/inventory/move', authMiddleware, (req, res) => {
  const { productId, type, fromLocation, toLocation, quantity, reference } = req.body;
  const newMovement = {
    id: mockMovements.length + 1,
    product_id: productId,
    type,
    from_location_id: fromLocation,
    to_location_id: toLocation,
    from_loc: fromLocation,
    to_loc: toLocation,
    quantity,
    reference_doc: reference,
    user_name: req.user.id === 1 ? 'Manager User' : 'Staff User',
    product_name: mockProducts.find(p => p.id === productId)?.name || 'Unknown',
    created_at: new Date().toISOString()
  };
  mockMovements.push(newMovement);
  res.json({ message: 'Stock operation successful' });
});

app.get('/api/inventory/history', authMiddleware, (req, res) => {
  res.json(mockMovements);
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`\n========================================`);
  console.log(`✅ Server running on port ${PORT}`);
  console.log(`📱 Frontend: http://localhost:5173`);
  console.log(`⚙️  API: http://localhost:5000/api`);
  console.log(`\n🔐 Demo Credentials:`);
  console.log(`   Manager: manager@test.com / password123`);
  console.log(`   Staff: staff@test.com / password123`);
  console.log(`========================================\n`);
});