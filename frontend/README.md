# eCommerce MERN Stack Application

This repository contains the code for an eCommerce website built using the MERN stack (MongoDB, Express, React, Node.js). 

## Project Structure

The project is organized into two main directories: `backend` and `frontend`.

### Backend

The backend is built with Node.js and Express, and it handles all the server-side logic, including API endpoints and database interactions.

- **src/controllers**: Contains controller functions for handling requests related to products, users, and orders.
- **src/models**: Defines Mongoose models for the application's data.
- **src/routes**: Contains route definitions that link API endpoints to their respective controller functions.
- **src/middleware**: Includes middleware functions for tasks such as authentication and error handling.
- **src/app.js**: The entry point for the backend application, initializing the Express app and connecting to the database.
- **package.json**: Lists dependencies and scripts for the backend.

### Frontend

The frontend is built with React and provides the user interface for the eCommerce website.

- **src/components**: Contains reusable React components such as buttons, forms, and product cards.
- **src/pages**: Includes the main pages of the application, such as the Home page.
- **src/App.jsx**: The main component that sets up routing and layout for the frontend application.
- **src/index.js**: The entry point for the frontend application, rendering the App component into the DOM.
- **package.json**: Lists dependencies and scripts for the frontend.

## Getting Started

To get started with the project, follow these steps:

1. Clone the repository:
   ```
   git clone <repository-url>
   ```

2. Navigate to the backend directory and install dependencies:
   ```
   cd ecommerce-mern/backend
   npm install
   ```

3. Set up your MongoDB database and update the connection string in `src/app.js`.

4. Start the backend server:
   ```
   npm start
   ```

5. In a new terminal, navigate to the frontend directory and install dependencies:
   ```
   cd ecommerce-mern/frontend
   npm install
   ```

6. Start the frontend application:
   ```
   npm start
   ```

## Frontend Setup

Recommended: create a Vite + React app inside this folder.

Options:
- Vite (recommended, fast):
  ```
  npx create-vite@latest . --template react
  npm install
  npm run dev
  ```

- Create React App:
  ```
  npx create-react-app .
  npm start
  ```

Environment:
- Vite: use `VITE_API_URL` in `.env`
- CRA: use `REACT_APP_API_URL` in `.env`

Example usage in code:
- `fetch(\`\${import.meta.env.VITE_API_URL}/products\`)`  // Vite
- `fetch(\`\${process.env.REACT_APP_API_URL}/products\`)` // CRA

Backend runs at: `http://localhost:5000`
API mount point: `/api`
So `VITE_API_URL` or `REACT_APP_API_URL` should be: `http://localhost:5000/api`

## Usage

Once both the backend and frontend are running, you can access the eCommerce website in your browser at `http://localhost:3000`. 

You can explore the API endpoints provided by the backend to manage products, users, and orders.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any enhancements or bug fixes.

## License

This project is licensed under the MIT License.