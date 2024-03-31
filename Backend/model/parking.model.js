const mongoose = require('mongoose');

const parkingSchema = new mongoose.Schema({
  name: String,
  address: String,
  places: Number,
  price: Number,
  description: String,
  imageUrl: String
});

const Parking = mongoose.model('Parking', parkingSchema);

module.exports = Parking;