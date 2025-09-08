import express from 'express';
const routes = express.Router();
import { productController, userController, orderController } from '../controllers/index.js';

// Product routes
routes.post('/products', productController.createProduct);
routes.get('/products', productController.getProducts);
routes.get('/products/:id', productController.getProductById);
routes.put('/products/:id', productController.updateProduct);
routes.delete('/products/:id', productController.deleteProduct);

// User routes
routes.post('/users', userController.createUser);
routes.get('/users', userController.getUsers);
routes.get('/users/:id', userController.getUserById);
routes.put('/users/:id', userController.updateUser);
routes.delete('/users/:id', userController.deleteUser);

// Order routes
routes.post('/orders', orderController.createOrder);
routes.get('/orders', orderController.getOrders);
routes.get('/orders/:id', orderController.getOrderById);
routes.put('/orders/:id', orderController.updateOrder);
routes.delete('/orders/:id', orderController.deleteOrder);

export default routes;