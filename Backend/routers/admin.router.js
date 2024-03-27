const router = require('express').Router();
const adminController = require("../controller/adminController");
const superAdminController = require('../controller/superadminController');
const supervisorController = require('../controller/supervisorController');

// Admin routes
router.post('/admin/login', adminController.logina);

// Define other admin routes as needed

// Superadmin routes
router.post('/superadmin/login', superAdminController.loginsa);

// Define other superadmin routes as needed

// Supervisor routes
router.post('/supervisor/login', supervisorController.logins);

// Define other supervisor routes as needed

module.exports = router;
