# FoodieGo 🔥

**Lahore's Favorite Food Delivery Platform**

A full-stack food delivery application built with Node.js and modern web technologies. FoodieGo connects customers, restaurants, and delivery riders in a seamless ecosystem for ordering and delivering food.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Running the Application](#running-the-application)
- [Project Workflow](#project-workflow)
- [User Roles](#user-roles)
- [Key Scripts](#key-scripts)
- [Database & Storage](#database--storage)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)

---

## 🎯 Overview

FoodieGo is a comprehensive food delivery platform designed specifically for Lahore. It provides:

- **Customers** with a marketplace to browse restaurants and place food orders
- **Restaurants** with a dashboard to manage menus, orders, and delivery
- **Riders** with a tracking system to manage deliveries efficiently

The application features real-time updates using Socket.io, automatic image optimization, and a fallback database system for maximum reliability.

---

## ✨ Features

### For Customers
- 📱 Browse restaurants and food items
- 🛒 Add items to cart and checkout
- 🔐 Secure login and signup
- 👤 User profile management
- 📦 Track orders in real-time
- 💳 Multiple payment options

### For Restaurants
- 📊 Restaurant dashboard
- 📋 Menu management
- 📈 Order management system
- 🍽️ Food item management with photos
- 📱 Real-time order notifications

### For Riders
- 📍 Delivery tracking
- 🗺️ Route management
- 💰 Earnings dashboard
- ✅ Order acceptance/completion

### General
- 🔄 Real-time updates via Socket.io
- 📷 Image upload and optimization
- 👨‍💼 Multi-role authentication
- 📁 Document verification system

---

## 📁 Project Structure

```
Online Food Ordering/
├── public/                          # Frontend static files
│   ├── index.html                   # Landing page
│   ├── css/
│   │   └── style.css               # Global styles
│   ├── customer/                    # Customer portal
│   │   ├── index.html              # Marketplace/Home
│   │   ├── login.html              # Customer login
│   │   ├── signup.html             # Customer signup
│   │   ├── cart.html               # Shopping cart
│   │   ├── product-view.html       # Product details
│   │   └── track-order.html        # Order tracking
│   ├── restaurant/                  # Restaurant portal
│   │   ├── index.html              # Restaurant dashboard
│   │   ├── login.html              # Restaurant login
│   │   ├── signup.html             # Restaurant signup
│   │   └── dashboard.html          # Order management
│   └── riders/                      # Rider portal
│       ├── index.html              # Rider home
│       ├── login.html              # Rider login
│       ├── signup.html             # Rider signup
│       └── dashboard.html          # Delivery management
│
├── server/                          # Backend API (Node.js)
│   └── [API routes and logic]
│
├── uploads/                         # User data storage
│   └── users/
│       ├── customers/              # Customer profiles & docs
│       ├── restaurants/            # Restaurant profiles & photos
│       └── riders/                 # Rider profiles & docs
│
├── package.json                     # Project dependencies
├── run_server.bat                   # Windows server launcher
├── update_images_v2.js             # Image optimization utility
├── command.txt                      # Execution instructions
└── .gitignore                      # Git ignore rules
```

---

## 🛠️ Tech Stack

### Frontend
- **HTML5** - Semantic markup
- **Tailwind CSS** - Utility-first CSS framework
- **Font Awesome** - Icon library
- **Socket.io Client** - Real-time communication

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework (via server)
- **Socket.io** - WebSocket communication

### Database
- **MongoDB** (primary) - NoSQL database
- **File-DB** - Built-in fallback database system

### Storage
- **Local File System** - User uploads and images

---

## 📦 Prerequisites

Before you begin, ensure you have installed:

- **Node.js** (v14 or higher) - [Download here](https://nodejs.org/)
- **npm** (comes with Node.js)
- **MongoDB** (optional - app falls back to File-DB if unavailable)
- **Windows** (recommended for batch file execution)

Check installation:
```bash
node --version
npm --version
```

---

## 🚀 Installation & Setup

### Option 1: Automatic Setup (Windows)

Simply double-click the batch file:
```
run_server.bat
```

This will automatically:
1. ✅ Check Node.js installation
2. 📦 Install all dependencies
3. 🌱 Seed sample data
4. 🖼️ Update product images to high quality
5. 🔍 Detect MongoDB availability
6. 🧹 Clean up port conflicts

### Option 2: Manual Setup

1. **Clone or navigate to the project:**
   ```bash
   cd "Online Food Ordering"
   ```

2. **Install root dependencies:**
   ```bash
   npm install
   ```

3. **Install server dependencies:**
   ```bash
   cd server
   npm install
   cd ..
   ```

4. **Create environment file (.env):**
   ```
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/foodiego
   NODE_ENV=development
   ```

5. **Seed sample data (optional):**
   ```bash
   npm run create-sample
   ```

---

## ▶️ Running the Application

### Start Development Server

**Using npm:**
```bash
npm run dev
```

**Using batch file (Windows):**
```bash
.\run_server.bat
```

**Direct Node.js:**
```bash
cd server
npm start
```

The server will run on **http://localhost:5000** by default.

Access the application:
- **Landing Page:** `http://localhost:5000/index.html`
- **Customer Portal:** `http://localhost:5000/customer/`
- **Restaurant Portal:** `http://localhost:5000/restaurant/`
- **Rider Portal:** `http://localhost:5000/riders/`

---

## 🔄 Project Workflow

### Customer Journey
1. **Sign up** → Create customer account
2. **Browse** → Explore restaurants and menus
3. **Order** → Add items to cart and checkout
4. **Pay** → Complete payment
5. **Track** → Monitor order status in real-time
6. **Receive** → Get delivery confirmation

### Restaurant Workflow
1. **Register** → Create restaurant account
2. **Setup** → Add restaurant info and photos
3. **Manage Menu** → Add/edit food items
4. **Dashboard** → Monitor incoming orders
5. **Prepare** → Process and mark orders ready
6. **Track** → Monitor rider delivery status

### Rider Workflow
1. **Register** → Create rider account
2. **Dashboard** → View available deliveries
3. **Accept** → Pick up delivery orders
4. **Navigate** → Track route to customer
5. **Deliver** → Confirm delivery completion
6. **Earnings** → View payment and statistics

---

## 👥 User Roles

### Customer
- Browse restaurants and food items
- Manage cart and orders
- Track deliveries in real-time
- Manage profile and addresses
- View order history

### Restaurant Owner
- Manage restaurant profile
- Upload restaurant photos
- Add and manage food items with images
- Process incoming orders
- Track delivery status
- View analytics and earnings

### Delivery Rider
- Accept delivery requests
- Track delivery routes
- Update order status
- Manage earnings and documents
- View delivery history

---

## 📝 Key Scripts

| Script | Command | Description |
|--------|---------|-------------|
| Start Server | `npm start` | Run production server |
| Dev Server | `npm run dev` | Run development server with auto-reload |
| Install All | `npm run install-all` | Install all dependencies |
| Update Images | `npm run update-images` | Optimize and update product images |
| Create Sample | `npm run create-sample` | Seed database with sample restaurant |

---

## 💾 Database & Storage

### Database Options

**MongoDB (Recommended)**
- Primary database for production
- Stores user accounts, restaurants, orders, menus
- Connection via `MONGODB_URI` environment variable

**File-DB (Fallback)**
- Built-in fallback system
- Automatically activated if MongoDB unavailable
- Perfect for development without MongoDB installed

### File Storage

**Upload Directory Structure:**
```
uploads/users/
├── customers/
│   ├── [customer-id]/
│   │   ├── documents/     # ID proofs, verification docs
│   │   └── profile/       # Profile pictures
├── restaurants/
│   ├── [restaurant-id]/
│   │   ├── documents/     # Business license, registration
│   │   ├── photos/        # Restaurant and food photos
│   │   └── profile/       # Logo and banner
└── riders/
    ├── [rider-id]/
    │   ├── documents/     # License, verification docs
    │   └── profile/       # Profile pictures
```

---

## 🔧 Troubleshooting

### Issue: "Node.js is not installed"
**Solution:** Download and install from https://nodejs.org/

### Issue: "Port 5000 already in use"
**Solution:** The batch file automatically cleans ports. If manual setup:
```bash
# Windows PowerShell
Get-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess | Stop-Process
```

### Issue: MongoDB connection failed
**Solution:** Install MongoDB or ensure it's running. The app will fallback to File-DB automatically.

### Issue: Module not found errors
**Solution:** Reinstall dependencies:
```bash
npm run install-all
```

### Issue: Images not loading
**Solution:** Run the image update script:
```bash
npm run update-images
```

---

## 📞 Support & Contact

For issues, questions, or contributions:
- **Email:** mufarooq729@gmail.com
- **Platform:** FoodieGo - Lahore's Favorite Food Delivery

---

## 📄 License

This project is proprietary software. All rights reserved.

---

## 🎉 Getting Started

1. **Quick Start:**
   ```bash
   run_server.bat
   ```

2. **Open Browser:**
   - Visit `http://localhost:5000`

3. **Test Accounts:**
   - Use the signup forms to create test accounts for each role

4. **Explore:**
   - Try customer, restaurant, and rider portals

---

**Made with ❤️ for Lahore**

Last Updated: 2026-06-27
