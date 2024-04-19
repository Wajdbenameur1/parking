const mongoose = require('mongoose');
const db = require('../config/db');
const Schema = mongoose.Schema;

const parkingSchema = new Schema({
  name: {
    type: String,
    required: true
  },
  longitude: {
    type: String,
    required: true
  },
  latitude: {
    type: String,
    required: true
  },
  places: {
    type: Number,
    required: true,
    min: 0
  },
  price: {
    type: Number,
    required: true,
    min: 0
  },
  latitude:String,
  longitude:String,
  description: String,
  imageUrl: String
});



const Parking = db.model('Parking', parkingSchema);

module.exports = Parking;
