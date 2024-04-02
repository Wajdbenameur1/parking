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
    const parkings = await Parking.find({},'id name places'); // Sélectionnez uniquement les champs nécessaires
    res.status(200).json(parkings);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};
exports.deleteParking = async (req, res) => {
  try {
    const parkingId = req.params.id;
    // Recherchez le parking dans la base de données par son ID et supprimez-le
    const deletedParking = await Parking.findByIdAndDelete(parkingId);
    if (!deletedParking) {
      return res.status(404).json({ error: 'Parking not found' });
    }
    res.status(200).json({ message: 'Parking deleted successfully' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};
exports.getAllParkings = async (req, res) => {
  try {
    const parkings = await Parking.find();
    res.json(parkings);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
exports.getParkingById = async (req, res) => {
  try {
    const parking = await Parking.findById(req.params.id);
    if (!parking) {
      return res.status(404).json({ msg: 'Parking not found' });
    }
    res.json(parking);
  } catch (err) {
    console.error(err.message);
    res.status(500).send('Server Error');
  }
};
exports.updateParking = async (req, res) => {
  const { name, address, places, price, description } = req.body;
  try {
    let parking = await Parking.findById(req.params.id);
    if (!parking) {
      return res.status(404).json({ msg: 'Parking not found' });
    }

    parking.name = name;
    parking.address = address;
    parking.places = places;
    parking.price = price;
    parking.description = description;

    // Vérifiez s'il y a une nouvelle image
    if (req.file) {
      // Si une nouvelle image est fournie, mettez à jour l'URL de l'image
      parking.imageUrl = req.file.path;
    }

    await parking.save();

    res.json({ msg: 'Parking updated successfully' });
  } catch (err) {
    console.error(err.message);
    res.status(500).send('Server Error');
  }
};