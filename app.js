
const express = require('express');
const path = require('path');

const app = express();

// Serve frontend files
app.use(express.static(path.join(__dirname, 'public')));

// Health check API
app.get('/health', (req, res) => {
    res.status(200).json({
        status: 'UP'
    });
});

app.get('/', (req, res) => {
    res.send('Welcome to Node-First Application!');
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});

module.exports = app;

