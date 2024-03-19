const express = require('express');
const router = express.Router(); // Utilisez router pour définir les routes
const UserController = require("../controller/user.controller");
const service=require("../services/user.services");
const jwt = require('jsonwebtoken');

const authMiddleware = (req, res, next) => {
  const token = req.headers.authorization;

  if (!token) {
    return res.status(401).json({ message: "Unauthorized" });
  }

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.user = decoded;
    next();
  } catch (error) {
    return res.status(401).json({ message: "Invalid token" });
  }
};



router.post('/registration', UserController.register);
router.post('/login', UserController.login);


router.post('/reset-password', UserController.resetPassword);
router.get('/info', authMiddleware, UserController.getUserInfo);








// Exportez router pour l'utiliser dans votre fichier principal
module.exports = router;
