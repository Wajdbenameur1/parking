const Parking = require('../model/parking.model');

exports.uploadImage = (req, res, next) => {
  if (!req.file) {
    return res.status(400).json({ error: 'No image uploaded' });
  }
  // Récupérer le chemin de l'image uploadée depuis req.file.path
  const imageUrl = req.file.path;
  res.status(200).json({ imageUrl });
};

exports.addParking = async (req, res) => {
  try {
    const { name, address, places, price, description, imageUrl } = req.body;
    // Créer un nouvel objet Parking avec les données reçues
    const newParking = new Parking({
      name,
      address,
      places,
      price,
      description,
      imageUrl
    });
    // Enregistrer le parking dans la base de données
    await newParking.save();
    res.status(201).json({ message: 'Parking added successfully' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};
exports.getParkings = async (req, res) => {
  try {
    const parkings = await Parking.find({}, 'name places'); // Sélectionnez uniquement les champs nécessaires
    res.status(200).json(parkings);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};
