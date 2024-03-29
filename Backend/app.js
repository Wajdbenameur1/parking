const express = require('express');
const bodyParser= require('body-parser')
const userRoute=require('./routers/user.router');
const adminRoute=require('./routers/admin.router');
const app = express();
app.use(bodyParser.json());
app.use('/admins',adminRoute);
app.use('/',userRoute);
module.exports = app;