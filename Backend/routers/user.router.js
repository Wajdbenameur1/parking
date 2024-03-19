const express = require('express');
const router = express.Router(); // Utilisez router pour définir les routes
const UserController = require("../controller/user.controller");
const service=require("../services/user.services");
const jwt = require('jsonwebtoken');





router.post('/registration', UserController.register);
router.post('/login', UserController.login);


router.post('/reset-password', UserController.resetPassword);








// Exportez router pour l'utiliser dans votre fichier principal
module.exports = router;
