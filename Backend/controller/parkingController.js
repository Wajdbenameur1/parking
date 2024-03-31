const Parking = require('../model/parking.model');

exports.addParking = async (req, res) => {
  try {
    const { name, address, places, price, description, imageUrl } = req.body;
    const newParking = new Parking({
      name,
      address,
      places,
      price,
      description,
      imageUrl
    });
    await newParking.save();
    res.status(201).json({ message: 'Parking added successfully' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};
