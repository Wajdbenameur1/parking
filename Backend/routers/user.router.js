const router = require('express').Router();
const UserController = require("../controller/user.controller");
const passport = require('passport');

router.post('/registration', UserController.register);
router.post('/login', UserController.login);

// Route pour l'authentification Facebook
router.get('/facebook', passport.authenticate('facebook', { scope: 'email' }));

// Callback de l'authentification Facebook
router.get('/facebook/callback', 
  passport.authenticate('facebook', { failureRedirect: '/auth/facebook/error' }),
  (req, res) => {
    // Rediriger vers une page de succès après l'inscription via Facebook
    res.redirect('/auth/facebook/success');
  }

);
router.post('/reset-password',UserController.resetPassword);

module.exports = router;
