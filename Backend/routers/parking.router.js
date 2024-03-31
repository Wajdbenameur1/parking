const express = require('express');
const router = express.Router();
const parkingController = require('../controller/parkingController');

router.post('/addParking', parkingController.addParking);

module.exports = router;
