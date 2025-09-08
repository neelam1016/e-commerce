# eCommerce MERN Stack Project

This repository contains the code for an eCommerce website built using the MERN stack (MongoDB, Express, React, Node.js). 

## Project Structure

The project is divided into two main parts: the backend and the frontend.

```
ecommerce-mern
├── backend
│   ├── src
│   │   ├── controllers        # Contains controller functions for handling requests
│   │   ├── models             # Contains Mongoose models for the application's data
│   │   ├── routes             # Contains route definitions for the backend API
│   │   ├── middleware         # Contains middleware functions for authentication and error handling
│   │   └── app.js             # Entry point for the backend application
│   ├── package.json           # Backend dependencies and scripts
│   └── README.md              # Documentation for the backend
├── frontend
│   ├── src
│   │   ├── components         # Contains reusable React components
│   │   ├── pages              # Contains page components for the application
│   │   ├── App.jsx            # Main component for routing and layout
│   │   └── index.js           # Entry point for the frontend application
│   ├── package.json           # Frontend dependencies and scripts
│   └── README.md              # Documentation for the frontend
└── README.md                  # Overall documentation for the entire project
```

## Getting Started

### Prerequisites

- Node.js
- MongoDB

### Installation

1. Clone the repository:
   ```
   git clone <repository-url>
   cd ecommerce-mern
   ```

2. Install backend dependencies:
   ```
   cd backend
   npm install
   ```

3. Install frontend dependencies:
   ```
   cd frontend
   npm install
   ```

### Running the Application

1. Start the backend server:
   ```
   cd backend
   npm start
   ```

2. Start the frontend application:
   ```
   cd frontend
   npm start
   ```

### API Documentation

Refer to the `backend/README.md` for detailed API usage and endpoints.

### Frontend Usage

Refer to the `frontend/README.md` for details on how to navigate and use the frontend application.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any improvements or bug fixes.