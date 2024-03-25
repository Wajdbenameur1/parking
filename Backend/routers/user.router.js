const express = require('express');
const router = express.Router(); // Utilisez router pour définir les routes
const UserController = require("../controller/user.controller");
const service=require("../services/user.services");






router.post('/registration', UserController.register);
router.post('/login', UserController.login);


router.post('/reset-password', UserController.resetPassword);
router.put('/update', UserController.updateUser);
router.delete('/delete_account', UserController.deleteAccount);
router.post('/add-vehicle', UserController.addVehicle);











// Exportez router pour l'utiliser dans votre fichier principal
module.exports = router;
