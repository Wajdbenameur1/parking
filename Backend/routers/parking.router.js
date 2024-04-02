const express = require('express');
const router = express.Router();
const parkingController = require('../controller/parkingController');
const multer = require('multer');
const path = require('path');

// Définir le dossier de destination pour les fichiers uploadés
const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, 'uploads/');
  },
  filename: function (req, file, cb) {
    // Extraire l'extension du fichier d'origine
    const ext = path.extname(file.originalname);
    // Générer un nom de fichier unique avec l'extension
    cb(null, file.fieldname + '-' + Date.now() + ext);
  }
});
const upload = multer({ storage: storage,
limits:{fileSize:200*1024*1024} });

// Ajouter la route pour gérer l'upload d'image
router.post('/uploadImage', upload.single('image'), parkingController.uploadImage);

// Ajouter la route pour ajouter un parking avec l'image
router.post('/addParking', upload.single('image'), parkingController.addParking);
router.get('/getparkings', parkingController.getParkings);
router.delete('/:id',parkingController.deleteParking);
router.get('/:id', parkingController.getParkingById);
router.put('/:id', upload.single('image'), parkingController.updateParking);
module.exports = router;
