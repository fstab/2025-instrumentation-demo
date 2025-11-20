// Example using Express.js
const express = require('express');
const path = require('path');
const app = express();

// Include route files
const usersRoute = require('./routes/users');

app.use('/users', usersRoute)

app.use(express.static(path.join(__dirname, '../react-client/build')));

// Example defining a route in Express
//app.get('/', (req, res) => {
//    res.send('<h1>Hello, Express.js Server!</h1>');
//});

// Example specifying the port and starting the server
const port = process.env.PORT || 3000; // You can use environment variables for port configuration
app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});
