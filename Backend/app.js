const express = require('express');
const bodyParser= require('body-parser')
const userRoute=require('./routers/user.router');
const adminRoute=require('./routers/admin.router');
const parkingRoutes = require('./routers/parking.router');
const parkingVisitedRoutes = require('./routers/parkingVisted.router');
const licenseRouter = require('./routers/license.router');
const paymentRouter = require('./routers/payment.router');
const ticketRouter = require('./routers/ticket.router');

const app = express();
app.use(bodyParser.json());
app.use('/admins',adminRoute);
app.use('/',userRoute);
app.use('/parking', parkingRoutes);
app.use('/parkingV', parkingVisitedRoutes);
app.use('/license', licenseRouter);
app.use('/api',paymentRouter);
app.use('/ticket',ticketRouter);
module.exports = app;
