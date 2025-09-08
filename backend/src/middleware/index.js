
// Middleware for authentication
export const authenticate = (req, res, next) => {
    // Authentication logic here
    next();
};

// Middleware for error handling
export const errorHandler = (err, req, res, next) => {
    console.error(err.stack);
    res.status(500).send('Something broke!');
};

// Export router if other modules rely on it
export { authenticate,errorHandler };